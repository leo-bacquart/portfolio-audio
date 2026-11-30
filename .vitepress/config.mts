import { defineConfig } from 'vitepress'

// https://vitepress.dev/reference/site-config
export default defineConfig({
  lang: 'fr-FR',
  title: "Léo Bacquart",
  description: "Électronique audio, prototypage/assemblage matériel et développement logiciel/embarqué",
  base: '/',
  cleanUrls: true,
  themeConfig: {
    outline: {
      level: [2, 3],
      label: 'Sommaire'
    },
    nav: [
      { text: 'CV (PDF)', link: '/CV_Leo_Bacquart.pdf', target: '_blank' }
    ],

    sidebar: [
      {
        text: 'Profil',
        items: [
          { text: 'Présentation / Compétences', link: '/' },
        ]
      },
      {
        text: 'Projets Hardware & Audio',
        items: [
          { text: 'Synthé Ambika', link: '/ambika' },
          { text: 'Clavier Lily58', link: '/lily58' }
        ]
      }
    ],

    socialLinks: [
      { icon: 'github', link: 'https://github.com/leo-bacquart/portfolio-audio' }
    ],

    docFooter: {
      prev: 'Page précédente',
      next: 'Page suivante'
    }
  }
})
