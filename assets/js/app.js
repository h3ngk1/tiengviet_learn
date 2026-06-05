document.addEventListener('DOMContentLoaded', () => {
    const navToggle = document.querySelector('[data-nav-toggle]');
    const nav = document.querySelector('[data-nav]');

    if (navToggle && nav) {
        navToggle.addEventListener('click', () => nav.classList.toggle('open'));
    }

    document.querySelectorAll('[data-speak]').forEach((button) => {
        button.addEventListener('click', () => {
            if (!('speechSynthesis' in window)) {
                button.disabled = true;
                button.textContent = 'TTS unavailable';
                return;
            }

            const utterance = new SpeechSynthesisUtterance(button.dataset.speak || '');
            utterance.lang = 'vi-VN';
            utterance.rate = 0.82;
            speechSynthesis.cancel();
            speechSynthesis.speak(utterance);
        });
    });

    document.querySelectorAll('[data-reveal-card]').forEach((button) => {
        button.addEventListener('click', () => {
            const card = button.closest('.flashcard');
            if (card) {
                card.classList.add('revealed');
            }
        });
    });

    document.querySelectorAll('[data-toggle-translation]').forEach((button) => {
        button.addEventListener('click', () => {
            const target = document.querySelector(button.dataset.toggleTranslation);
            if (target) {
                target.classList.toggle('visible');
            }
        });
    });

    document.querySelectorAll('[data-quiz-option]').forEach((button) => {
        button.addEventListener('click', () => {
            const group = button.closest('[data-quiz-group]');
            if (!group) {
                return;
            }
            group.querySelectorAll('[data-quiz-option]').forEach((option) => {
                option.disabled = true;
                option.classList.toggle('correct', option.dataset.correct === '1');
            });
            if (button.dataset.correct !== '1') {
                button.classList.add('wrong');
            }
        });
    });
});
