import Link from "next/link";
import Affiche from "../components/Affiche";
import { toggleFavori } from "@/actions/favoris";
export default function CarteLivre({ livre, favori }) {
  return (
    <div className="col-6 col-md-3">
      <article className="card h-100">
        <Link href={`/livres/${livre.id}`}>
          <Affiche src={livre.image} alt={livre.titre} />
        </Link>

        <div className="card-body d-flex flex-column">
          <h6>{livre.titre}</h6>
          <p className="text-secondary small">
            {livre.auteur?.prenom} {livre.auteur?.nom} –{livre.annee}
          </p>

          <form action={toggleFavori} className="mt-auto">
            <input type="hidden" name="bookId" value={livre.id} />
            <input type="hidden" name="dejaFavori" value={favori ? "1" : "0"} />
            <button
              className={`btn btn-sm w-100 ${favori ? "btn-dark" : "btn-outline-dark"}`}
            >
              {favori ? "Retirer des favoris" : "Ajouter aux favoris"}
            </button>
          </form>
        </div>
      </article>
    </div>
  );
}
