Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D537360A6F62
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 17:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=g2eTZoSx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7984610E9E5;
	Wed, 16 Dec 2026 17:12:40 +0000 (UTC)
Received: from mail-oa1-f99.google.com (mail-oa1-f99.google.com
 [209.85.160.99])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 870A910E9E5
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 17:12:34 +0000 (UTC)
Received: by mail-oa1-f99.google.com with SMTP id
 586e51a60fabf-49429181ce9so1344706fac.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:12:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797441153; x=1798045953;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dRYNe3T1md7V81ea/nAMSe1uy1LUuxQj5cM2BmLE2Ow=;
 b=VEW+kvtWTof8520N4eCNWOAJW/y3DhPv6Uml/XV8jfaA2Ox6vllNl5Ctr9Hx+sTfFN
 e7n/0/+z+Xi0mnkPfVqM3h+mY+ZM2jvrfZ30CND2g87foiefbHelp7IQ8C5aov1gqkYo
 Wjff2GFJCQs0l7IGs9UBmN5riqMVNE2JyGyYuzRZWahsJH+qE0EhH6evomyvb7zA0ZMB
 5jWhyKcTfUhIjtP6/j3BhapjlyIXItWFHXBNg03/aCjpSxGbwowweT/HsW/F4yVohqwM
 385wF8dNM0lUSt+S0Pz6kQDjjS586fklNHMh2iSxBDqeC18O7ZUWnPdbV0Cf5tKgs3TC
 Mv3g==
X-Forwarded-Encrypted: i=1;
 AL+hErHYreCixTPn5Fn1TkEFzIvk6e0XL7j+ebs5/dfVXe0IXOkhsXpnrVyUDFSS7ytwiP0bzQ8RWRlV@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGVSoLRj2nPddyVjB1kr05k+eHS5tkvq6rUBOScYNtDwp/RShyP
 14hAN8vv18/yISZnF4wNYfiHFOo8qwZpXuTA9jZ6oqkMfdWDvlpHQLPyks4RWgAK8SNsx3gozR2
 WAclgz6CGa5un0uGIs3JHKBgAxkkUWzTjI2biXxXSoLSfuW/GQe7MLG05ZBuvak8h02Zy1CuF+G
 THmCLuswSxt0RPAMku3s1n9VE1PxZuUc1NKhyaBAun0GQxmJo/zwZbvHVimBhF3dU+tlCSjxSUz
 50YWgH93V0nA3kpsw==
X-Gm-Gg: AZFdTZd1jBh9t2NO2EOsibpLyFV95ydSxwMg56fc2ZFkxTpbDOVKPPgIesLPSJby4CP
 L8nIpUAdpdNoELC9uAGFGMDjSI7RTUANn37/gE12OflxX63K5Bzog1kUsS+DeI4U+rV3ewmZ00V
 MRzcpECSRcZET/dNnXpyJJsXJNir4YdPnAcuHY2bDS29s1IXvT/VWdGT25wljXcY+dmJ8vcwjfC
 BnuVJX5OEwiJwDTgx3xNzWuaPgy6euyK20FQJiU9qD7fTUFWplxqSQ7XvSxIdxFWpBT2Lk4xtum
 6WsYLfbFlJkX8Ux0jfAKVgIWOcNDdJgVwS2FbENNyCwbKAcb6ljZkekrQSccOdF8IDvXcEy22Bb
 6h9w3XAvRmbkurtioOoBQBqR5s8aiS3JO/RiBvEtsSkgX6/uxEXbAzA7Yfi4TZdlHtsw=
X-Received: by 2002:a05:6820:1345:b0:71a:fa06:4dc8 with SMTP id
 006d021491bc7-71f6a6ef4a1mr2669075eaf.56.1797441153498; 
 Wed, 16 Dec 2026 09:12:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 ([144.49.247.127]) by smtp-relay.gmail.com with ESMTPS id
 586e51a60fabf-50b08b8952asm16297fac.9.2026.12.16.09.12.33
 for <amd-gfx@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 16 Dec 2026 09:12:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4915ba023d4so1628355f8f.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1797441152; x=1798045952;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dRYNe3T1md7V81ea/nAMSe1uy1LUuxQj5cM2BmLE2Ow=;
 b=g2eTZoSxkCega4fdLRg0i4thvT8O7NFZlJ5MHvEcw218xgFUNC2Fy5S397A2yslOY9
 RuUCuRgMtWqsfYcDX/5gDJJEVBskwWFoFmPxG2pDP0FA/LuAtmAS0W8qLwL1bFMVNkPl
 AvUkC4BvvPL5IcCd0u6onbaVJ6lXgF8ZDbJo0=
X-Forwarded-Encrypted: i=1;
 AL+hErGWOi+3y8a1I4rduX9J7Sxma+XLqlnMmm8iZ2vk6UPGA8Fy45mJeYIrZtdOu5eUQNFDgBzBJT6k@lists.freedesktop.org
X-Received: by 2002:a05:6000:4301:b0:4a6:b87:d77f with SMTP id
 ffacd0b85a97d-4ea5b993d20mr6426207f8f.12.1797441151343; 
 Wed, 16 Dec 2026 09:12:31 -0800 (PST)
X-Received: by 2002:a05:6000:4301:b0:4a6:b87:d77f with SMTP id
 ffacd0b85a97d-4ea5b993d20mr6426121f8f.12.1797441150826; Wed, 16 Dec 2026
 09:12:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
From: Ian Forbes <ian.forbes@broadcom.com>
Date: Wed, 16 Dec 2026 11:12:18 -0600
X-Gm-Features: Aa3M54rY2RGNnRE_BYFFp_tT9ZsNftYpDAh6d5l_aperJZGEDE17rjii3vZO-2g
Message-ID: <CAO6MGtgcS8aNEevqG-uVv8r7zjDkEDV=T-5fTA0bPtKhu=Hu0w@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256; boundary="0000000000005f82e10662c36161"
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005f82e10662c36161
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:46=E2=80=AFPM Mario Limonciello
<mario.limonciello@amd.com> wrote:

> +/**
> + * enum drm_gpu_type - kind of GPU a &drm_device drives
> + */
> +enum drm_gpu_type {
> +       /** @DRM_GPU_UNKNOWN: The driver does not report the GPU type. */
> +       DRM_GPU_UNKNOWN =3D 0,
> +       /**
> +        * @DRM_GPU_INTEGRATED: An integrated GPU, for example an APU or =
SoC
> +        * GPU sharing system memory.
> +        */
> +       DRM_GPU_INTEGRATED,
> +       /** @DRM_GPU_DISCRETE: A discrete GPU. */
> +       DRM_GPU_DISCRETE,
> +};

Please add a VIRTUAL type.

--0000000000005f82e10662c36161
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
z9qD+M/gv501voVOIxK6HaEYo9dCABF+gUEPKF1Gja+YG5bi2jJPrAnf/rFQvxUATGThRhPP89SQ
3K9hxA/hT3rl+RKCYMBG6+AiQOnoTPax1XfuQ7hi0eor9SK9N8NsrAVnxMFAmPKwrlin5iCk5PUF
5o5rWrBUQ3Avrp3sukBN0MZC7jtZCVc/fXCKKA9H5cLMt8GdzA9I5dCWGN+gHQgc0SQbwiBmghfg
ZHC5AU+WJyXT+//xHh3WQg8bW089P0ECAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
aWFuLmZvcmJlc0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFH5y7QAO/OZBgPYFjPopkSxR2gZRMA0GCSqG
SIb3DQEBCwUAA4ICAQBTw/KmOQ/2VmNvavL6nwXI9Gv2IfJz9qpkYC1UU7e+RGl17b5LQSTBJtk6
QzOTFeywdk321lYnbqFSpPVlJC0bSeP+7kEgzQ51u607VSHVDZxOQDg9FlspgnMZ4zofmkhvYtra
wj0aWXky6Pici6HotIScFryAW3juTqiTeF/WQLb83lrXHJgVwuQpPsGydeWAMg7HF77IGhPGeXCe
vN5+FkaNa5p9swxfIpgkmNA6xuqeNreQEhPe6XerDVEVsib7HYfF4WAHJbhwRe80cpVCcUZF3ucx
TaAFPWhoDq7O82yGkxzKmDPYYO3gjRhQ/2Zxvdgkw+p4eM9pfsS7P3GEwj9t2iIM4YDc/vWhp/bQ
ObsmleizfNYET812PkzpQVgt9HAUrG8lGAkTEzPS4Wm0rXMrg4RtEDuACNRyoJZS2VboUQ4KYbR5
2Oxepjnpu6r3dqO+PJstVzNabpJGvEG+xl9TxP2CVvtejo9dG5nHeNZrIfFJ67+sUSRUMOg3zEas
D7FWsI36eJ8LkZkXqkIjdEEw0+1/e9NUup8hh9j/XpSY9sOEL6fm18OsOADZDreGAYIBGNbwUuC6
BVwlmuGr+YFVHTHgRcFitfPlbZBaFAEZpJACgLMby7iTo7/sTguR6w9/pZ0IZfRHvom39Uo0HoPh
W87VZcIXkwF/UXk+DjGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDH6b
z/2LSc7vm8OCcjANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgY7mRm+I5RVyVJcCc
I0Q8XqS6cIZCMIWEAxOQwQ6f4BEwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE2MTcxMjMyWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAJED8BnCbGht5kvRBS2Zpa/zt/ScF6wCUOW5GQWlpQH6r9Wh677+x
e6gFA5OYgCZkBU+PUB4oD0dQFc1L8JNejjxXHq/rCK8YIJGhnK9QbcDjQTD7eznXHv0iV5TVAMHR
QH1UB2s84RgT+S3rvNu1ASnS7Tjy888wsIwkjVdvSThQbDe9Z8H4eWvJgNMQSfK49IvinfaDSbtf
8eWtpP+DVbjV2RvlJAmh3Wxn6ZdUahpiUmEnTivtiCFJXQ5LRrQbe070UYT8YlWXloe+aTmzj5g2
g45MElg+NvRftUaTBd4jaIAKzzViZMl7tw5Yv9vEZ29SaL4p2SZHV4VvEy+EOg==
--0000000000005f82e10662c36161--
