# Implantação da V2

No projeto novo do Cloudflare Pages, usar este repositório, branch main, raiz do repositório, sem comando de build e diretório de saída public. O Pages carrega functions/ a partir da raiz. Usar o endereço pages.dev atribuído ao novo projeto.

## Agenda

Criar um banco Cloudflare D1 exclusivo da V2. Aplicar migrations/0001_base.sql e migrations/0002_calendario_v2.sql, nessa ordem, uma única vez. Vincular o banco ao ambiente de produção do Pages com o nome DB e fazer novo deploy. Usar outro banco para previews. Verificar /api/availability: deve retornar 200, os intervalos de datas e coverageEnd. Sem banco a consulta retorna 503 e o site orienta consultar por WhatsApp. O seed preserva os bloqueios do ZIP original até 10/02/2027. Reconciliar novas reservas antes de ampliar a cobertura.

## Administração, financeiro e contratos

O banco guarda reservas, pagamentos em centavos e referências privadas a versões dos contratos. A agenda pública só lê as duas datas de cada bloqueio. O formulário inicia uma consulta pelo WhatsApp. A confirmação é feita pela administração.

Para colocar operações administrativas em produção, implementar rotas privadas com autenticação e autorização de administrador, ligar os pagamentos às reservas e associar cada documento a um objeto de armazenamento privado. A geração exige modelo contratual aprovado e dados do contratante. Manter planilhas de clientes e documentos fora do Git e de public/.
