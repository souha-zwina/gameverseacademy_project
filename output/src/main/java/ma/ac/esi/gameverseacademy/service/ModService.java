package ma.ac.esi.gameverseacademy.service;

import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.repository.ModRepository;

import java.util.List;
import java.util.stream.Collectors;

public class ModService {

    private final ModRepository modRepository = new ModRepository();

    /** Pour l'admin : tous les mods (PENDING + APPROVED). */
    public List<Mod> getAllMods() {
        return modRepository.getAllMods();
    }

    /** Pour le client : uniquement les mods approuvés. */
    public List<Mod> getApprovedMods() {
        return modRepository.getApprovedMods();
    }

    /** Filtre les mods approuvés par catégorie. */
    public List<Mod> getApprovedModsByCategory(String category) {
        return modRepository.getApprovedMods().stream()
            .filter(m -> m.getCategory() != null &&
                         m.getCategory().equalsIgnoreCase(category))
            .collect(Collectors.toList());
    }

    /** Soumet un nouveau mod (status PENDING par défaut). */
    public boolean submitMod(Mod mod) {
        if (mod.getTitle() == null || mod.getTitle().trim().isEmpty()) return false;
        return modRepository.insertMod(mod);
    }

    /** Admin approuve un mod. */
    public boolean approveMod(int modId) {
        return modRepository.approveMod(modId);
    }

    /** Admin rejette (supprime) un mod. */
    public boolean rejectMod(int modId) {
        return modRepository.rejectMod(modId);
    }
}
