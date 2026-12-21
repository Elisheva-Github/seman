
-- SEMAN database schema backup
-- Restore order respects foreign-key dependencies.

CREATE TABLE IF NOT EXISTS public.neighborhoods (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    slug text NOT NULL,
    name text NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    logo_url text DEFAULT ''::text NOT NULL,
    published boolean DEFAULT true NOT NULL,
    created_at timestamptz DEFAULT now() NOT NULL,
    CONSTRAINT neighborhoods_description_check
        CHECK (char_length(description) <= 1000),
    CONSTRAINT neighborhoods_name_check
        CHECK (char_length(name) >= 1 AND char_length(name) <= 120),
    CONSTRAINT neighborhoods_slug_check
        CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$' AND char_length(slug) <= 80),
    PRIMARY KEY (id),
    UNIQUE (slug)
);

CREATE TABLE IF NOT EXISTS public.businesses (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    slug text NOT NULL,
    name text NOT NULL,
    category text DEFAULT ''::text,
    description text DEFAULT ''::text,
    phone text DEFAULT ''::text,
    email text DEFAULT ''::text,
    website text DEFAULT ''::text,
    address text DEFAULT ''::text,
    hours text DEFAULT ''::text,
    image_url text DEFAULT ''::text,
    logo_url text DEFAULT ''::text,
    favicon_url text DEFAULT ''::text,
    gallery_urls jsonb DEFAULT '[]'::jsonb,
    whatsapp text DEFAULT ''::text,
    published boolean DEFAULT true,
    created_at timestamptz DEFAULT now(),
    show_in_examples boolean DEFAULT true NOT NULL,
    send_visit_report_email boolean DEFAULT false NOT NULL,
    show_recommendations boolean DEFAULT true NOT NULL,
    neighborhood_id uuid,
    FOREIGN KEY (neighborhood_id)
        REFERENCES public.neighborhoods(id) ON DELETE SET NULL,
    PRIMARY KEY (id),
    UNIQUE (slug)
);

CREATE TABLE IF NOT EXISTS public.business_visits (
    id bigint NOT NULL,
    business_id uuid NOT NULL,
    visited_at timestamptz DEFAULT now() NOT NULL,
    FOREIGN KEY (business_id)
        REFERENCES public.businesses(id) ON DELETE CASCADE,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.seman_audience_categories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title text NOT NULL,
    icon text DEFAULT '📍'::text NOT NULL,
    display_order integer DEFAULT 0 NOT NULL,
    published boolean DEFAULT true NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.seman_recommendations (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    customer_name text NOT NULL,
    content text NOT NULL,
    display_order integer DEFAULT 0 NOT NULL,
    published boolean DEFAULT true NOT NULL,
    created_at timestamptz DEFAULT now() NOT NULL,
    business_id uuid,
    FOREIGN KEY (business_id)
        REFERENCES public.businesses(id) ON DELETE CASCADE,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.seman_settings (
    id boolean DEFAULT true NOT NULL,
    send_visit_report_email boolean DEFAULT false NOT NULL,
    show_recommendations_section boolean DEFAULT false NOT NULL,
    updated_at timestamptz DEFAULT now() NOT NULL,
    CHECK (id = true),
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.seman_site_content (
    section_key text NOT NULL,
    content jsonb DEFAULT '{}'::jsonb NOT NULL,
    previous_content jsonb,
    visible boolean DEFAULT true NOT NULL,
    updated_at timestamptz DEFAULT now() NOT NULL,
    CONSTRAINT seman_site_content_content_check
        CHECK (jsonb_typeof(content) = 'object'
               AND octet_length(content::text) < 60000),
    CONSTRAINT seman_site_content_previous_content_check
        CHECK (previous_content IS NULL OR
               (jsonb_typeof(previous_content) = 'object'
                AND octet_length(previous_content::text) < 60000)),
    CONSTRAINT seman_site_content_section_key_check
        CHECK (section_key = ANY (ARRAY[
            'header', 'hero', 'audience', 'why', 'how',
            'examples', 'contact', 'recommendations', 'footer'
        ])),
    PRIMARY KEY (section_key)
);
