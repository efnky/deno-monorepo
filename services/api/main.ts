const port = Number(Deno.env.get("PORT") ?? 8000);

Deno.serve({ port }, () => new Response(`deno-monorepo services/api up on :${port}\n`));

console.log(`Listening on :${port}`);
