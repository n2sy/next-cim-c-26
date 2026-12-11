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

export const apiLivres = {
  tous: (token) => appel("/books/all", { token }),
  parId: (id, token) => appel(`/books/all/${id}`, { token }),
  creer: (livre, token) =>
    appel("/books/add", { methode: "POST", corps: livre, token }),
  modifier: (id, livre, token) =>
    appel(`/books/edit/${id}`, { methode: "PATCH", corps: livre, token }),
  supprimer: (id, token) =>
    appel(`/books/delete/${id}`, { methode: "DELETE", token }),
};

export const apiFavoris = {
  tous: (token) => appel("/favorite/all", { token }),
  ajouter: (bookId, token) =>
    appel(`/favorite/add/${bookId}`, { methode: "POST", token }),
  supprimer: (bookId, token) =>
    appel(`/favorite/delete/${bookId}`, {
      methode: "DELETE",
      token,
    }),
};
