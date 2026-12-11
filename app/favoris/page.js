import ApiHorsService from "../../components/ApiHorsService";
import CarteLivre from "../../components/CarteLivre";
import { APIError, apiFavoris } from "../../lib/api";
import { requireUser } from "../../lib/auth";
export default async function Favoris() {
  const session = await requireUser();
  let favoris;
  try {
    favoris = await apiFavoris.tous(session.apiToken);
  } catch (e) {
    if (e instanceof APIError)
      return <ApiHorsService message={e.message}></ApiHorsService>;
    throw e;
  }
  return (
    <>
      <h1 className="h4 mb-3">Vos favoris</h1>
      {favoris.length === 0 ? (
        <p className="text-secondary">Aucun favori pour l'instant.</p>
      ) : (
        <div className="row g-3">
          {favoris.map((livre) => (
            <CarteLivre key={livre.id} livre={livre} favori />
          ))}
        </div>
      )}
    </>
  );
}
