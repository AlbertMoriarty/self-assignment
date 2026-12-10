SELECT jsonb_pretty(jsonb_agg(jsonb_build_object(
    'title', c.title,
    'topics', (
        SELECT jsonb_agg(jsonb_build_object(
            'slug', t.slug,
            'title', t.title,
            'blocks', (
                SELECT jsonb_agg(jsonb_build_object('kind', b.kind, 'content', b.content)
                                 ORDER BY b.position)
                FROM blocks b WHERE b.topic_id = t.id
            )
        ) ORDER BY t.position)
        FROM topics t WHERE t.chapter_id = c.id
    )
) ORDER BY c.position))
FROM chapters c;
