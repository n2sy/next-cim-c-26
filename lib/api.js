let BASE = "http://localhost:3001";

export class ApiError extends Error {
  constructor(message, status) {
    super(message);
    this.status = status;
  }
}

async function appel(chemin, { methode = "GET", corps, token } = {}) {
  let reponse;

  console.log(methode, corps, chemin);
  try {
    reponse = await fetch(BASE + chemin, {
      method: methode,
      headers: {
        ...(corps !== undefined && { "Content-Type": "application/json" }),
        ...(token && { Authorization: `Bearer ${token}` }),
      },
      body: corps !== undefined ? JSON.stringify(corps) : undefined,
      cache: "no-store", // données toujours fraîches
    });
  } catch {
    throw new ApiError("L'API est injoignable", 500);
  }

  const donnees = await reponse.json();

  if (!reponse.ok) {
    throw new ApiError(donnees.message, reponse.status);
  }
  return donnees;
}

export const apiAuth = {
  // signup ne renvoie pas de jeton : l'utilisateur se connecte ensuite.
  inscription: (corps) => appel("/auth/signup", { methode: "POST", corps }),
  connexion: (corps) => appel("/auth/signin", { methode: "POST", corps }),
};
