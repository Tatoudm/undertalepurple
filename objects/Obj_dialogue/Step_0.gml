text_progress += text_speed * (delta_time / 1000000);
text_progress = min(text_progress, string_length(dialogue));

