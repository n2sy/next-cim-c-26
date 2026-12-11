"use server";
import { revalidatePath } from "next/cache";
import { APIError, apiFavoris } from "../lib/api";
import { requireUser } from "../lib/auth";
export async function toggleFavori(formData) {
  const session = await requireUser();
  const bookId = String(formData.get("bookId"));
  const dejaFavori = formData.get("dejaFavori") === "1";
  try {
    if (dejaFavori) await apiFavoris.supprimer(bookId, session.apiToken);
    else await apiFavoris.ajouter(bookId, session.apiToken);
  } catch (e) {
    if (!(e instanceof APIError)) throw e;
    // 409 (déjà favori) / 404 (déjà retiré) : l'état voulu est atteint
    if (e.status !== 409 && e.status !== 404);
    console.error("Favorirefusé :", e.message);
  }
  // La navbar (badge) est dans le layout : on revalide tout l'arbre.
  revalidatePath("/", "layout");
}
