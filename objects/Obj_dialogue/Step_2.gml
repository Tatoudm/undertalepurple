// Autoriser la validation après avoir relâché Entrée
if !keyboard_check(vk_enter)
{
    can_advance = true;
}

// Validation d'une réponse
if choice_active && can_advance && keyboard_check_pressed(vk_enter)
{
    // Enregistrer la réponse sélectionnée
    selected_choice = choice_pos;

    // Récupérer le texte de la réaction
    var reaction = choices_dialogue[selected_choice];

    // Récupérer le portrait de la réaction
    var reaction_portrait = choices_portrait[selected_choice];

    // Conserver le son du personnage
    var reaction_sound = noone;

    if page < array_length(dialogue_sound)
    {
        reaction_sound = dialogue_sound[page];
    }

    // Remplacer les anciens tableaux
    dialogue = [reaction];
    portrait = [reaction_portrait];
    dialogue_sound = [reaction_sound];

    // Réinitialiser le dialogue
    page = 0;
    page_count = array_length(dialogue);
    text_progress = 0;
    previous_progress = 0;

    // Désactiver les choix
    choice_active = false;
    choices = [];
    choice_pos = 0;

    exit;
}

// Gestion normale du dialogue
if can_advance && keyboard_check_pressed(vk_enter)
{
    // Terminer instantanément l'écriture
    if text_progress < string_length(dialogue[page])
    {
        text_progress = string_length(dialogue[page]);
        previous_progress = floor(text_progress);
    }
    else
    {
        // Passer à la page suivante
        if page < page_count - 1
        {
            page += 1;
            text_progress = 0;
            previous_progress = 0;
        }
        else
        {
            // Fermer le dialogue
            instance_destroy();
        }
    }
}