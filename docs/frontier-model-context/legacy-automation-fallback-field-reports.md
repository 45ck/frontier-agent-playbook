# Legacy automation fallback field reports

This document is an issue-sourced example library.

It mixes public bug reports, forum posts, product docs, and published studies because the pattern shows up both as a direct failure and as the workaround builders adopt afterward.

Treat these as public field reports and design signals, not as controlled benchmark results.

## Taxonomy

- retrieval fallback: search and RAG systems regress to exact-match bias, brittle hybrid heuristics, or unstable ranking behavior
- routing fallback: chatbots, supervisors, and tool-using agents regress to keyword triggers, deterministic switchboards, or hidden branch logic
- UI fallback: browser and UI automation regress to brittle selectors, shallow click logic, or false beliefs about page state
- extraction fallback: document handling regresses to regexes, templates, provider splits, or over-specified schemas
- hiring and workflow fallback: systems overfit to keywords, static filters, and deterministic cutoffs instead of broader semantic judgment

Common spine:

- exact-match bias
- brittle selectors and templates
- hand-written branching
- loss of semantic state

When the system cannot trust agentic reasoning, it collapses back into old automation primitives.

## Retrieval and search

1. A PDF RAG system gets a conversational query like "give me books about anatomy," but BM25 treats every term too literally, so generic words pollute the candidate set and the anatomy chunks do not surface cleanly. Source: [Microsoft Learn Q&A](https://learn.microsoft.com/en-us/answers/questions/5709693/azure-ai-search-semantic-hybrid-search-conversatio?utm_source=chatgpt.com)
2. A team adds semantic ranker to a strong vector setup and relevance gets worse instead of better, because the reranker is now pushing the correct documents down. Source: [Microsoft Learn Q&A](https://learn.microsoft.com/en-au/answers/questions/5780377/semantic-ranker-is-a-documented-limitation-with-ve)
3. A hybrid search stack returns obviously bad keyword hits mixed in with good semantic hits, because the full-text side is still being interleaved rather than truly dominated by the better semantic result. Source: [typesense/typesense issue #1964](https://github.com/typesense/typesense/issues/1964)
4. Turning on hybrid search with a semantic ratio causes facet counts and returned hits to behave unexpectedly, so the system acts more like a brittle retrieval heuristic than a trustworthy semantic retriever. Source: [meilisearch issue #4494](https://github.com/meilisearch/meilisearch/issues/4494)
5. An exact vector already present in a 67 million item database fails to appear even in the top 100 nearest results, which breaks the assumption that semantic similarity is enough by itself. Source: [weaviate issue #7977](https://github.com/weaviate/weaviate/issues/7977)
6. A sparse+dense hybrid search returns the right item with the wrong scoring logic, so downstream ranking is built on broken arithmetic rather than meaningful evidence. Source: [qdrant issue #6421](https://github.com/qdrant/qdrant/issues/6421)
7. The same Azure hybrid query returns different top chunks across runs, even after attempts to stabilize it, so developers cannot treat it like a reliable grounding layer. Source: [Azure vector samples issue #209](https://github.com/Azure/azure-search-vector-samples/issues/209)
8. A team indexes thousands of PDFs with vector and semantic search and still cannot get accurate answers, which is what happens when RAG is treated like a plug-in replacement for deeper retrieval design. Source: [Microsoft Learn Q&A](https://learn.microsoft.com/en-us/answers/questions/5630301/azure-search-ai-is-not-providing-accurate-result)
9. Queries over product codes, specialized jargon, dates, and people's names still need exact keyword behavior, so a purely semantic approach falls back on the cases businesses often care about most. Source: [Azure hybrid search overview](https://learn.microsoft.com/en-us/azure/search/hybrid-search-overview)
10. Even GitHub issue search was reported as not supporting true exact-match quotes, so searching for one exact title still matched partial substrings like `06`. Source: [GitHub community discussion #17956](https://github.com/orgs/community/discussions/17956)

## Chatbots, FAQs, and intent systems

11. A Rasa FAQ bot ends up with a custom bypass layer that skips next-action prediction and just looks up FAQ answers directly, because single-question and single-answer flows were simpler than the dialogue system. Source: [Rasa community thread](https://forum.rasa.com/t/faq-bot-knowledge-base/742)
12. A builder with several hundred FAQ intents reports very long training and randomness in next-action prediction, then considers collapsing many intents into one generic action. Source: [Rasa community thread](https://forum.rasa.com/t/faq-bot-knowledge-base/742)
13. Another Rasa user explicitly asks how to do full-text keyword search over FAQ questions and says they may stop using NLP because of conflicts, which is textbook fallback from semantic interpretation to keyword retrieval. Source: [Rasa full text search thread](https://forum.rasa.com/t/rasa-full-text-search-input/60176)
14. In a booking flow, replying with just `5` risks being misread as the booking intent itself, so the workaround is to force unnatural literal phrasing like `5 people`. Source: [Rasa custom action thread](https://forum.rasa.com/t/use-listen-action-inside-custom-action-and-get-users-response/1507)
15. Teams scaling FAQ bots were already using many real-customer examples per intent and still had to do heavy training-data cleanup, showing how fragile intent buckets become when phrasing drifts. Source: [Rasa community thread](https://forum.rasa.com/t/faq-bot-knowledge-base/742)
16. People wanting one generic action class for many chatbot actions are warned that branching on prior intent inside one class hides dialogue distinctions and weakens what the dialogue model can actually learn. Source: [Rasa custom action class thread](https://forum.rasa.com/t/handling-multiple-custom-actions-with-a-single-class/13090)
17. In a large n8n assistant, `Did you watch the F1 race?` matched `watch` for movies before it matched `F1` for sports, because deterministic rule order became the real router. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
18. In the same system, `bank statement` worked but `bank statements` did not, because pluralization broke the rule layer. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
19. A follow-up like `Verstappen always does well` failed after an F1 discussion because the system depended on literal trigger words instead of maintaining real conversational context. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
20. A single-word greeting like `Hey` matched unrelated rules that merely contained `hey`, so the fix was to swap operators by hand instead of using a better semantic classifier. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)

## Tool routing and agent orchestration

21. An n8n user sees `None of your tools were used in this run` for calendar actions because the agent cannot confidently map the request to the exact tool names. Source: [n8n calendar tool thread](https://community.n8n.io/t/i-need-help-with-excuting-my-calender-tools-connected-to-my-ai-agent/264446)
22. Another n8n builder's recruitment agent hallucinates and does not use the job database, even though the intended workflow is simple and grounded in Sheets data. Source: [n8n recruitment agent thread](https://community.n8n.io/t/my-ai-agent-is-dumb-or-is-my-prompt-dumber/232796)
23. A custom code tool receives only a generic `query` payload while the built-in calculator behaves differently, leading to wrong output types and tool misuse because the tool contract is unclear. Source: [n8n custom code tool thread](https://community.n8n.io/t/some-help-to-understand-how-ai-agent-custom-code-tool-need-to-be-used/48006)
24. One builder concluded that keyword routing beat AI tool selection in production after the model chose wrong tools and hallucinated tool names, so the solution became deterministic switch rules. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
25. In that same workflow, HTTP nodes dropped original context like `chatId`, `source`, and `userId`, so extra deterministic handler plumbing had to be bolted on to preserve state. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
26. Document extraction stayed inconsistent until the builder added explicit location hints, field-label variants, format instructions, and concrete examples, meaning the agent needed a handcrafted schema crutch. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
27. Building three document types in parallel caused inconsistent patterns and rework, so the workaround was to reduce everything to one deterministic vertical slice first. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
28. A LangGraph user asks for no hardcoded routing across document and live data sources, and the recommended answer is evidence-based routing from probe results and structured outputs, not keywords. Source: [LangChain forum thread](https://forum.langchain.com/t/design-of-supervisor-node-in-langraph-which-do-correct-routing-of-user-query/2906)
29. A migrated LangChain agent with RAG and tool use starts producing empty AI messages and no tool calls at all, showing how brittle orchestration gets when routing and agent state are not explicit enough. Source: [LangChain forum thread](https://forum.langchain.com/t/version-0-3-27-migration-to-version-1-0-2-now-the-langchain-agent-fails-to-produce-a-meaningful-response-resulting-in-an-empty-aimessage-content-and-no-tool-calls-or-additional-kwargs/1948)
30. OpenAI's prompt guidance explicitly calls out low-context tool routing early in a session as a recurring weak point, which is exactly where many builders compensate with rule routers. Source: [OpenAI prompt guidance](https://developers.openai.com/api/docs/guides/prompt-guidance)

## Browser and UI automation

31. A builder reports that every browser automation tool eventually broke because CSS selectors went stale after site redesigns, turning the agent into selector whack-a-mole. Source: [DEV Community post](https://dev.to/tacosyhorchata/css-selectors-were-breaking-my-ai-agent-so-i-eliminated-them-5bei)
32. Playwright's docs recommend user-facing locators and explicit contracts for resilience, because DOM-tied selectors are known to be brittle when the UI changes. Source: [Playwright locators docs](https://playwright.dev/docs/locators)
33. A visible `Select lenses` button could not be clicked by browser-use even though it was plainly on screen, so the system failed at the exact point where a human would not. Source: [browser-use issue #273](https://github.com/browser-use/browser-use/issues/273)
34. browser-use was unable to toggle a visible control despite repeated interaction attempts, another case of static interaction logic failing on a live interface. Source: [browser-use issue #1009](https://github.com/browser-use/browser-use/issues/1009)
35. A wallet-connect flow failed repeatedly on a MetaMask Wallet button because of shadow DOM complexity, and retries did not recover it. Source: [browser-use issue #1998](https://github.com/browser-use/browser-use/issues/1998)
36. A popup flow with a visible `Receive` button worked in Playwright text-click tests but not in browser-use, which then kept searching and scrolling instead of completing the step. Source: [browser-use issue #426](https://github.com/browser-use/browser-use/issues/426)
37. Another browser-use bug report shows a clickable nav menu built from a `div` was not recognized as interactive at all, so the agent could not even see a control a human would instantly use. Source: [browser-use issue #842](https://github.com/browser-use/browser-use/issues/842)
38. In one browser-use case, `element.click` logged as a success even though the click did not actually change page state, so the agent moved on with a false belief about what happened. Source: [browser-use issue #1311](https://github.com/browser-use/browser-use/issues/1311)
39. Selenium users reported that a browser update made locators stop working even though the same code had worked on an earlier Chrome version, which is classic deterministic UI fragility. Source: [selenium issue #12257](https://github.com/SeleniumHQ/selenium/issues/12257)
40. Selenium users also reported cases where page source clearly contained the elements, but Selenium still could not find even `html` or `body`, proving that `DOM exists` is not the same as robust actionable state. Source: [selenium issue #14058](https://github.com/SeleniumHQ/selenium/issues/14058)

## Documents, extraction, and hiring systems

41. invoice2data users describe template debugging as so cryptic that even experienced users could not understand the error path, making regex-template extraction hard to refine safely. Source: [invoice2data issue #339](https://github.com/invoice-x/invoice2data/issues/339)
42. Multi-page scanned invoices were reported to use only the first page's text, so the deterministic extraction pipeline silently dropped the rest of the document. Source: [invoice2data issue #271](https://github.com/invoice-x/invoice2data/issues/271)
43. Open-source invoice extraction comparisons call out template drift directly: a supplier changes layout and the pipeline starts returning empty fields until someone rewrites the template. Source: [Invoice Data Extraction comparison](https://invoicedataextraction.com/blog/open-source-ocr-invoice-extraction)
44. An n8n user with heterogeneous invoices reports that the RAG agent struggles to extract fixed JSON fields when units and field names vary by provider, so the advice becomes provider detection first, then specialized prompts or sub-agents. Source: [n8n invoice extraction thread](https://community.n8n.io/t/best-approach-to-extract-data-from-heterogeneous-pdf-invoices-using-rag-in-n8n/116434)
45. LandingAI describes the older pattern at scale: OCR and template systems read text but fail to understand layout and relationships, causing misplaced fields, broken structures, and long manual review loops. Source: [LandingAI invoice parsing article](https://landing.ai/blog/invoice-parsing-at-scale-with-agentic-document-extraction)
46. In resume screening, keyword matching is described as missing strong candidates badly enough that recruiters stop trusting the system and fall back to manual review. Source: [Brainner article](https://www.brainner.ai/blog/article/the-benefits-of-semantic-search-over-keyword-matching-in-resume-screening)
47. Harvard Business School says automated HR platforms often screen out promising candidates simply because they do not tick every box, even when they are qualified. Source: [HBS Working Knowledge](https://www.library.hbs.edu/working-knowledge/how-to-tap-the-talent-automated-hr-platforms-miss)
48. The same HBS work reports that many employers using these systems rely on them for first-cut ranking, while hidden workers often fail to make that first cut. Source: [HBS Working Knowledge](https://www.library.hbs.edu/working-knowledge/how-to-tap-the-talent-automated-hr-platforms-miss)
49. HBS also reports a specific deterministic filter where workers with a work-history gap above a threshold are often dropped from the pool. Source: [HBS Working Knowledge](https://www.library.hbs.edu/working-knowledge/workers-juggling-caregiving-employers-need-to-rethink)
50. HBS further describes this as a structural problem in which automated hiring tools systematically overlook a large population of qualified and available workers with non-standard histories. Source: [Harvard Business School BIGS](https://www.hbs.edu/bigs/harvard-research-fuller-hidden-workers)

## Design takeaway

Do not just ask whether the deterministic layer "works most of the time."

Ask:

- where semantic state is being lost
- where hand-written branching is replacing model judgment
- where exact-match bias is replacing fuzzy reasoning
- where the system can no longer recover when the world changes shape

That is usually where legacy automation fallback is already happening.
