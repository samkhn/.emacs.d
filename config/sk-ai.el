;;; sk-ai.el --- Local language models -*- lexical-binding: t; -*-

(use-package ellama
  :defer t
  :config
  (require 'llm-ollama)
  (setopt ellama-language "English")
  (setopt ellama-provider
          (make-llm-ollama
           :chat-model "deepseek-coder-v2" :embedding-model "deepseek-coder-v2")))

(provide 'sk-ai)
;;; sk-ai.el ends here
