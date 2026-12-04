export class APIError extends Error {
  constructor(message, status) {
    super(message);
    this.status = status;
  }
}

async function appel(chemin, { methode = "GET", corps, token } = {}) {
  let response;
  console.log(methode, corps, chemin);

  try {
    response = await fetch("http://localhost:3001" + chemin, {
      method: methode,
      body: corps != undefined ? JSON.stringify(corps) : undefined,
      headers: {
        ...(corps != undefined && { "Content-Type": "application/json" }),
        ...(token != undefined && { Authorization: `Bearer ${token}` }),
        cache: "no-store",
      },
    });
  } catch {
    throw new APIError("Impossible de se connecter à l'API", 500);
  }
  const data = await response.json();

  if (!response.ok) {
    throw new APIError(data.message, data.statusCode);
  }
  return data;
}

export const apiAuth = {
  inscription: (corps) => appel("/auth/signup", { methode: "POST", corps }),
  connexion: (corps) => appel("/auth/signin", { methode: "POST", corps }),
};
