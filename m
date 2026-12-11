Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0542606A325
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 16:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yL7wrEBV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 474D51134EE;
	Fri, 11 Dec 2026 16:03:14 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012009.outbound.protection.outlook.com
 [40.107.200.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DFEF10E9D8
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:03:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y1dDwarKj1NtEaGhWQ3CtT6JA1FbDgJ9iHjJohBAmYKOG0hypf4ZbidlQPy7XRG44Swo0CTDrB6WTu9gKPuajKKE4wFNimcGDXCtOQTejd16DEwHbf5/Ext7cfcq4yaQpqXlkwfqiAt+pNnE4W0i+Bwmek1YQx56HltKcXbEBqGPy8wlmAkTyLX4hvNtbzkwY1zoeaWAoq2cC5lst5VoBrc8UBxRs/PMNUHmeAqpzcAJAexFKo1Yvduc58P9m2zytHvo56UsoK3FmFcx0WaAiUjXooyOkmoXo2hc1wjFwXXJc5tLYhoAOoz9X+jYSCJdqx7H3ryzqdlJlwbLP7+Epg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CCVBvdOEY4QxAt+X8aiohj8qb8zlH6j+YBf1iGMezcA=;
 b=RRGwaBYFPlekNLSVdeNr2tn9kOEpMBUhv5P0vdZZXcKInWvqyQO+4oxUgQ9gZ0mO/0/2wrLDpO3no79Wy1KxkUGS1pNMwmOZO0WokRFEDvnlF6Y/ovQLl+OIKQazLlk2qarKCFIH+ccMdTEpazFoSEtYq9l4cS25Uqv4eMa1uFCveZV3ZAcrRBZrxOMKepYYqW/zseDxXm8z1GQGMvSVSp96OOBL/efl/JiysTWOs6YQwlQ46iKG6uUyN0wOapr+T4+zR0aWOtWXRAzDYi9rW8y7j+MUOLdpjG6KshjFiAnSzAI5Gux85HUYY0xnOcizn4TlldEpttX3D2yFYzhMMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CCVBvdOEY4QxAt+X8aiohj8qb8zlH6j+YBf1iGMezcA=;
 b=yL7wrEBV96COzT4dQQMSOY13Rd2+U38ZB4EgJK2ZE0BrYcEyQ7DNtrHtDdU+kVGKmh9Rxe2yZaH9pkeaya9L8EjwwBZOZ7lNrhlvZIcA1qJ1/A3ubGf8gWvW0iHFTmw1uVdsLKBFj7ZskVHJZCpahOzdatvEQujHi82iU8Uefa0=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by PH7PR12MB6418.namprd12.prod.outlook.com (2603:10b6:510:1fe::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:02:53 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 16:02:53 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3 6/9] drm/amdgpu: add NVE v0.5 IP block
Thread-Topic: [PATCH v3 6/9] drm/amdgpu: add NVE v0.5 IP block
Thread-Index: AQHdiNvMobKE/0D1EUWZt+GwrsYAvbdWrP4AgAFSlUU=
Date: Fri, 11 Dec 2026 16:02:53 +0000
Message-ID: <MN0PR12MB5978E56FEFDDB195BB02B1D995532@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-7-ruijing.dong@amd.com>
 <sashiko-outbox-261955@kernel.org>
In-Reply-To: <sashiko-outbox-261955@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|PH7PR12MB6418:EE_
x-ms-office365-filtering-correlation-id: f3ea81ee-2aea-422c-259f-08df57a036e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|22082099003|261022075727099003|56012099006|261022115727099003|10067099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261022113327099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|5023799004|11063799006|4143699003|6133799003|13003099007|8096899003|3023799007;
x-microsoft-antispam-message-info: n7/GhYnoaUi1jGXIzAm7shL6ysY/w9NAXSIf2zujFSe+VcQGp8YCaR0yVwLTgBEl4olwOcKWWWzQ1nB4PhJ5oSxbBH4q9TAZxku5K++PWI3efnLBJLskFyft3aXopwlB67GXKiHTfu8vVXPK1yoqfRRrQR2mNCQpUt3o0trosOxZdl7nV8OZn2OqqU43HuPn2Biououm0IPrqHqLuNhGgc0f/S7iFC8S3NnJBgoA2sOkgkZ9WtzVi8/f7G+pWohA9h0ffhQ16mOzW95Vy8YmvNAkm9vuVjar94sELSHDbf6p5advLZEVtFx7KwcjmC1q5vUCQ/BcHFmJ4wAYgmzC1G+LuCTp9v2KrzEVClf0rIQ/qQYAVAgcYLImxbrbLQILwP1MdBBz8GNB39EGoFaPZommohq0n7wJaDYC7JHzHJIrU5Fc83JQD8AeOcxFimoFrfHks+pXCF6lBrCsmS5BBaP0iS3Rn7+T/vZ2G8XS0/EA2jBAfuUm6zTdmCwFMw6NECnm+3haZOWjIpbgJxCTcYxvI/93pGIRHozDJh03t8eu0kMLj6yYd2Pm5fZxbNGrN/+2GvEZ1l79s3Y3bUl9guEDzja/mMOpzSwf0CVvRik4SZhnnxVaA8fVi5zE/DDfOCYn6NtdbSsOw5m0bj59N15Y7cpASWgcfRddVombkCc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(22082099003)(261022075727099003)(56012099006)(261022115727099003)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003)(13003099007)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?0rguxoJLi8mwEg8g/qDlYKrHWsVqNqhrPcr7fZ5oh3WtqxUEERF/Jjqe5PgO?=
 =?us-ascii?Q?xeDX2n7xo883Sn0t0ES49YJxRuj+LEZYxS3ebjrTcK9VJ2LvIGCjn6ByItsE?=
 =?us-ascii?Q?ZQgjNkO0lDw3f73W82fBIH8yr0fnJF1G2Lvcq2oMdxyXI/gtXIV2+EpJhAad?=
 =?us-ascii?Q?0zUrXRZSBJk+GI6JN5OMnAI72p056eijdu91dql706Fm6YjFzBwACXQHTKF7?=
 =?us-ascii?Q?odQPAoMZbtDq7j4uNmHPvmd9yfeKzMKte5ssuDKConTg3O+eQONP1Rc9q5GX?=
 =?us-ascii?Q?3hgYAlTev4j9BY6TzDhXu9nZvpmc1JuI4wO0PX43WQ4tonttRjclLhCsofzt?=
 =?us-ascii?Q?FnxwjlxdLVadTFM3V5Dj8qt9YyUT+JM07BxyAh0NSH6czLub5yRSgu9jUU4D?=
 =?us-ascii?Q?5YytgM6dIuBB+gO5Vu05SuXIt9vUJMrOFoVWczmFTeWkn0fjHX3hFmg3+dEE?=
 =?us-ascii?Q?GOviKqSM8g69HDTvfB4sUCdXuI2V3MzyfC6GQpjZwW/46NwrLtdMa0p7Gbs0?=
 =?us-ascii?Q?kqmu85j9bimVQcUmNAcCShdApA/JlV+o8NMCABAOUoe5GJPlIRIPVeU69Hil?=
 =?us-ascii?Q?st9AYJfnpa96U93+4PsSP21WNALYOByOYt1CneIP9HLo/wQwRuYoDtOTuibg?=
 =?us-ascii?Q?5+7tZtdZlXkF1UAo+d3cHxKk1PbSl5ZAoBS+6caC3GRmSXk+oZt/00vYkvEb?=
 =?us-ascii?Q?ife2WnfNQhhkg6MlKQ6qfDCy+1HzVLduVGCNK3jUO2EvKBEjWSW3g2AvivUE?=
 =?us-ascii?Q?dZmsVeq+TAVZnfTTS9MeBEH6UmL20N/wusyoFMA4FelyXqhD6SpRjSFc0RYF?=
 =?us-ascii?Q?elrWo/ezo3YLPbdH1OBhZ/hauvfmfaooY8oHPEFtz0nyqi2g+HD4f4/vgaPI?=
 =?us-ascii?Q?7HNSumSmHvqsdRVod6REWFVK1m9zmZ9J0wArL84ypzjgyOLFIkQOo0poN9Xe?=
 =?us-ascii?Q?H+HuC33yw9nLqztr+GqKBYC5mIv2Wuf+ONkuPbhz7bnKvQJjO0Eycdanvwry?=
 =?us-ascii?Q?uVuT66iGKaUjfk+hTvbTPS38s4ktAPAX0SSPnzit7f6rLBnNaxqv3hnK/Abm?=
 =?us-ascii?Q?2hp3hZ71EUt6ITsVUa4H3mpfsGqU9FSFGdgp+kVZAaRtrp63g9u/g2VC9tmn?=
 =?us-ascii?Q?4HPkTjBNtrP3eYZtdgz7iIczIH8uSyBv/bcd0IaqnmBB7uoucKXgoVvBkrbI?=
 =?us-ascii?Q?1PPXSmyz26/ui6fv7/kduIgEZMLx0aLz/fMWytanT9oZDrZO0cplxkRdXRW8?=
 =?us-ascii?Q?XAUp11WoS61VSi2MrW2tTCs22eUU2gF0NbKAVHGrgbIq8KJOW4ZjQ//9pUu+?=
 =?us-ascii?Q?KiMvip6Pf12QbPnXJJBTGnKqtayIHAODixGePIZH6XnioLFYkjpslPIxik2v?=
 =?us-ascii?Q?xzRoCdrn9O2l+InqKQpbkn4OttvClvX3KqpHBoboYWulo8to06Fdv+L8pFuU?=
 =?us-ascii?Q?wx4ODsLZ77Lge8gFxeWjwQjbtWK2d554mcCHFyUn04/iTdj+ksKgJ5ANgs2n?=
 =?us-ascii?Q?PMZsVv3Mrw6fWmNh/neWHTnaoLlZZIEdrTvXlM8IreeWAJKnU4oZ7vNyqTF4?=
 =?us-ascii?Q?Xo5a0IuNq09V5+eKUVxnmjWqdBpErsXQYZl9V0dXDNtmUGNX61D5Xz/ggpA8?=
 =?us-ascii?Q?D77Tr9lmnz8DAKLmh0vPWKbQdLR36es9bV1e+V/OB+z7FF41FCCloSDijIOZ?=
 =?us-ascii?Q?0pWtwiE47zl0aUx8ns7qb/NkkrSRKswwW/fFXuSK/u4kj1sb?=
Content-Type: multipart/alternative;
 boundary="_000_MN0PR12MB5978E56FEFDDB195BB02B1D995532MN0PR12MB5978namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3ea81ee-2aea-422c-259f-08df57a036e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 16:02:53.6547 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Nbdvx6h3MBkQMA53fzN0ERk/S4HC+PwGFhmEfIm1m2lXKpKAhPs1ftCZlecDFMyl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6418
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_MN0PR12MB5978E56FEFDDB195BB02B1D995532MN0PR12MB5978namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. Replies below.

> - [High] drm/amdgpu: missing HDP flushes and barriers for NVE v0.5 VRAM B=
O

Correction to my earlier answer: this is about the driver's own CPU
writes to the context BO, which the HDP_FLUSH ring command does not
cover. Will be fixed in v4: an HDP flush after those writes and before
the CMDQ_WPTR and doorbell writes, an HDP invalidate before the CPU reads
what the firmware wrote there, and READ_ONCE()/WRITE_ONCE() for the
ring_ctx rptr/wptr.

> - [High] drm/amdgpu: sleep in atomic in nve_v0_5_ring_doorbell()

SR-IOV VF is not part of this series.

> - [High] drm/amdgpu: nve_v0_5_cold_init() races with peer ring submit

No ring is written while nve_v0_5_cold_init() runs: every ring write starts=
 after
begin_use() returns, which is after the wake. Only ring->wptr_old is saved
before begin_use(), and no NVE path reads it; amdgpu_ring_undo() is never
called on NVE rings.

> - [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released slice=
s off

Queue removal only updates the scheduler's own state, so it does not need
the released slice. Only the log disable does, and nve_disable_logging()
sends it only when the nvefw_log debug parameter is set; its wait is
bounded by a timeout.

> - [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failure

On NVE 0.5.0 this cannot fail in this series: its slice control is not
part of it. On NVE 0.5.1 the base slice is on whenever subsys_up is set,
so a failure only leaves a released DEC/ENC slice off, the full_gate case
above.

> - [Medium] drm/amdgpu: resource leaks on error paths in nve_v0_5_sw_init(=
)

Will be fixed in v4: nve_v0_5_sw_init() will undo what it set up when it
fails, because the core skips sw_fini after a failed sw_init.

> - [Medium] drm/amdgpu: leak of NVE firmware and pg.lock on early init fai=
lure

The firmware part will be fixed in v4: a new early_fini will release it
when sw_init did not run. mutex_destroy() is a debug check only; pg.lock
holds no memory.

> - [Medium] drm/amdgpu: missing GPU page alignment in NVE DSS/ENC IB tests

The firmware needs only 256-byte alignment for these two context buffers,
which the direct IB pool gives. Only the DSS message buffer must be
page-aligned, and nve_v0_5_dss_submit_msg() aligns it.

> - [Medium] drm/amdgpu: stale nve.pg.slices skips slice power-on on resume

Will be fixed in v4: nve_v0_5_resume() will clear the slice mask on a
non-S0ix resume, as smu_resume() does.

> - [Medium] drm/amdgpu: NVE reset races with debugfs direct IB tests

Not NVE specific: amdgpu_job_timedout() runs every per-queue reset without
reset_domain->sem, so any queue reset can overlap the debugfs or
delayed-init IB tests; amdgpu_vcn_ring_reset() stops, tests and restarts
the rings of a VCN instance the same way. NVE stops all its schedulers
first, and the validation IBs take the begin_use fast path on purpose,
because they run with reset_mutex held.

> - [Medium] drm/amdgpu: nve_v0_5_hw_fini() leaves ring->sched.ready set af=
ter teardown

Will be fixed in v4: hw_fini will clear sched.ready of the NVE rings, so a
late job fails instead of waking the block; hw_init sets it again.

> - [Medium] drm/amdgpu: nve_v0_5_cold_init() races with ring emit after un=
gate failure

Valid, but only after a failed power-on, which is already an error path;
on the normal path no ring is written while nve_v0_5_cold_init() runs. The =
damage
stays in that queue's ring, and the timeout reset rebuilds it. VCN has the
same window: amdgpu_vcn_ring_begin_use() ignores a failed power-up, and a
peer ring's vcn_v3_0_start() then re-programs every ring of the instance.

> - [Medium] drm/amdgpu: AB-BA deadlock and ring races in nve_v0_5_reset_in=
stance()

Will be fixed in v4: nve_v0_5_reset_instance() will no longer stop rings wh=
ile it
holds reset_mutex. It stops all schedulers before it takes the mutex and
leaves them stopped on failure, so that second stop is not needed. The
ring races are the IB test overlap answered above.

> - [Low] drm/amdgpu: NVE MMIO waits treat U32_MAX reads as success

Will be fixed in v4: these three waits will fail with -EIO on an all-ones
read, like the boot wait.

> - [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips missing queues

Valid but narrow: it needs NVE 0.5.0 (its SMU and PSP support follows this
series), an IB test from debugfs, and a queue reset that has just failed.
At worst that test IB times out; the instance reset then adds all queues.

> - [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after -E=
TIMEDOUT

Valid, fault path only: it needs a hung scheduler at boot, resume or
reset. Each further sub-system then adds one more command timeout before
the same abort.

Thanks,
Ruijing
________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Thursday, 10 December 2026 19:47:58
To: Dong, Ruijing <Ruijing.Dong@amd.com>; amd-gfx@lists.freedesktop.org <am=
d-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 6/9] drm/amdgpu: add NVE v0.5 IP block

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] drm/amdgpu: missing HDP flushes and barriers for NVE v0.5 VRAM
  BO
- [High] drm/amdgpu: sleep in atomic in nve_v0_5_ring_doorbell()
- [High] drm/amdgpu: nve_v0_5_cold_init() races with peer ring submit
- [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released
  slices off
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failure
- [Medium] drm/amdgpu: resource leaks on error paths in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: leak of NVE firmware and pg.lock on early init
  failure
- [Medium] drm/amdgpu: missing GPU page alignment in NVE DSS/ENC IB
  tests
- [Medium] drm/amdgpu: stale nve.pg.slices skips slice power-on on
  resume
- [Medium] drm/amdgpu: NVE reset races with debugfs direct IB tests
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() leaves ring->sched.ready set
  after teardown
- [Medium] drm/amdgpu: nve_v0_5_cold_init() races with ring emit after
  ungate failure
- [Medium] drm/amdgpu: AB-BA deadlock and ring races in
  nve_v0_5_reset_instance()
- [Low] drm/amdgpu: NVE MMIO waits treat U32_MAX reads as success
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips missing
  queues
- [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after
  -ETIMEDOUT
--

commit 6de845c73651519a82b43959df69107d9277c891
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, covering power and
reset sequencing, ring buffer and scheduler command queue helpers, and
decode/encode/JPEG/VPP IB tests, and registers the NVE IP block type and
interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..5dfd4f9163169
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +     nve_v0_5_check_queue_info();
> +     amdgpu_nve_pg_init(adev);
> +     adev->nve.set_power =3D nve_v0_5_set_power;
> +
> +     for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +             adev->nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;
> +             r =3D amdgpu_nve_early_init(adev, i);
> +             if (r)
> +                     return r;
> +     }

[Severity: Medium]
Does this leak adev->nve.fw and leave adev->nve.pg.lock undestroyed if
device initialization fails before nve_v0_5_sw_init() completes?

If amdgpu_nve_early_init() fails, nve_v0_5_early_init() returns without
calling amdgpu_nve_pg_fini().  More broadly, if nve_v0_5_early_init()
succeeds and a later IP block fails early_init or sw_init,
amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() because status.sw is
still false, and nve_v0_5_ip_funcs has no early_fini callback to release
adev->nve.fw or destroy pg.lock.

[ ... ]

> +static void nve_v0_5_init_ring_ctx(struct amdgpu_nve_inst *nve,
> +                                enum nve_queue_type q)
> +{
> +     struct amdgpu_ring *ring =3D &nve->ring[q];
> +     struct nve_sched_cmd_ring_ctx *ring_ctx =3D nve->cmd_ring_ctrl.ring=
_ctx[q].cpu_addr;
> +
> +     nve->rb_frame_start_wptr[q] =3D 0;
> +
> +     ring_ctx->base_addr_lo =3D lower_32_bits(ring->gpu_addr);
> +     ring_ctx->base_addr_hi =3D upper_32_bits(ring->gpu_addr);
> +     ring_ctx->total_size_bytes =3D ring->ring_size;
> +     ring_ctx->block_size_bytes =3D NVE_RB_ALIGN_DW * sizeof(uint32_t);
> +     ring_ctx->wptr =3D 0;
> +     ring_ctx->rptr =3D 0;
> +     /* scheduler back-fills */
> +     ring_ctx->enable_doorbell_offset =3D 0;
> +     ring_ctx->enable_doorbell_mask =3D 0;
> +
> +     ring->wptr =3D 0;
> +     ring->wptr_old =3D 0;
> +     if (ring->wptr_cpu_addr)
> +             *ring->wptr_cpu_addr =3D 0;
> +     amdgpu_ring_clear_ring(ring);
> +}

[Severity: Medium]
Can nve_v0_5_cold_init() wipe an active peer ring while it is mid-submissio=
n
after an ungate failure?

Each active NVE ring has its own drm_gpu_scheduler workqueue.  If a gated
instance fails set_pg_state(AMD_PG_STATE_UNGATE) on ring q1,
amdgpu_nve_ring_begin_use() releases reset_mutex and returns void while
leaving vinst->gated true, so amdgpu_ib_schedule() still runs on q1:

CPU0 (ring q1)                    CPU1 (ring q2)
amdgpu_ib_schedule()
  amdgpu_nve_ring_begin_use()
    set_pg_state(UNGATE) fails
    unlock(reset_mutex)
  nve_v0_5_ring_ib_begin()
                                  amdgpu_nve_ring_begin_use()
                                    lock(reset_mutex)
                                    nve_v0_5_cold_init()
                                      nve_v0_5_init_ring_ctx(q1)
                                        ring->wptr =3D 0;  <-- corrupts q1
  nve_v0_5_close_frame()
  nve_v0_5_ring_set_wptr()

Zeroing ring[q1].wptr and clearing ring[q1].ring mid-frame can trip
WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and
if CPU1's ungate succeeds before CPU0 commits, CPU0 can ring the doorbell
with a torn frame or leave ring_ctx[q1]->wptr non-zero for a later
nve_add_queue().

[ ... ]

> +             r =3D amdgpu_nve_sw_init(adev, i);
> +             if (r)
> +                     return r;
> +
> +             amdgpu_nve_setup_ucode(adev, i);
> +
> +             adev->nve.inst[i].internal.data0 =3D mmUVD_GPCOM_VCPU_DATA0=
;
> +             adev->nve.inst[i].internal.data1 =3D mmUVD_GPCOM_VCPU_DATA1=
;
> +             adev->nve.inst[i].internal.cmd =3D mmUVD_GPCOM_VCPU_CMD;
> +
> +             for (int q =3D 0; q < NVE_QUEUE_TYPE__MAX; q++) {
> +                     if (!nve_v0_5_queue_active(q))
> +                             continue;
> +
> +                     ring =3D &adev->nve.inst[i].ring[q];
> +                     ring->use_doorbell =3D false;
> +                     ring->vm_hub =3D AMDGPU_MMHUB0(0);
> +                     snprintf(ring->name, sizeof(ring->name), "nve_%s_%u=
",
> +                              amdgpu_nve_queue_info[q].name, i);
> +                     r =3D amdgpu_ring_init(adev, ring, 512, &adev->nve.=
irq, i,
> +                                          AMDGPU_RING_PRIO_DEFAULT,
> +                                          &adev->nve.inst[i].sched_score=
);
> +                     if (r)
> +                             return r;
> +             }

[Severity: Medium]
Do these error returns leak the kernel BOs, bounce buffers, and rings
already initialized in nve_v0_5_sw_init()?

amdgpu_device_ip_init() only sets status.sw =3D true after sw_init() return=
s
0, so amdgpu_device_ip_fini() will not call nve_v0_5_sw_fini().  If
amdgpu_ring_init() fails on a later queue or amdgpu_nve_sw_init() fails on
a later instance, previously allocated pinned kernel BOs (context.vcpu_bo,
post_load_mem.vcpu_bo, ring BOs), debugfs log bounce buffers, and
adev->nve.fw are never released.

[ ... ]

> +     while (!(RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1) &
> +              NVE_SCHED_CMDQ_STATUS1_READY) && timeout--)
> +             usleep_range(1000, 2000);

[Severity: Low]
Can an all-ones (U32_MAX) MMIO read from a dropped PCIe link make
nve_init_cmd_queue() return 0 as if the command queue were ready?

Unlike nve_wait_sss_boot(), which explicitly rejects status1 =3D=3D U32_MAX
with -EIO, this loop, nve_wait_sss_log_status(), and
nve_disable_sss_logging() treat 0xffffffff as matching their status masks
and report success on a dead bus.

[ ... ]

> +     pcmd->completion.fence_addr_lo =3D lower_32_bits(ctrl->fence_gpu_ad=
dr);
> +     pcmd->completion.fence_addr_hi =3D upper_32_bits(ctrl->fence_gpu_ad=
dr);
> +
> +     fence_val =3D ++ctrl->fence_seq;
> +     pcmd->completion.fence_value_lo =3D lower_32_bits(fence_val);
> +     pcmd->completion.fence_value_hi =3D upper_32_bits(fence_val);
> +
> +     ctrl->wptr =3D (ctrl->wptr + 1) % AMDGPU_NVE_SCHED_QUEUE_SIZE;
> +     WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_WPTR,
> +                  ctrl->wptr * sizeof(struct nve_sched_cmd));

[Severity: High]
Are mb() and amdgpu_device_flush_hdp(adev, NULL) missing before notifying
firmware of writes to the VRAM-backed context BO?

amdgpu_nve_sw_init() allocates vinst->context.vcpu_bo with
AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT, which places the scheduler
command ring, completion fence, log headers, and per-queue ring_ctx in
VRAM behind HDP.  On dGPUs, passthrough APUs, or non-x86_64 hosts, MMIO
writes do not flush the HDP write buffer, so firmware can read stale pcmd
entries here (or stale ring_ctx->wptr in nve_v0_5_ring_set_wptr(), which
also lacks WRITE_ONCE(), as well as stale fence/log setup in
nve_init_cmd_queue() and nve_enable_logging()), causing boot timeouts or
missed doorbells.

On the read side, nve_wait_cmd_completion() polls *fence_addr without
amdgpu_device_invalidate_hdp(adev, NULL) or dma_rmb(), and
nve_v0_5_ring_get_rptr() reads ring_ctx->rptr without READ_ONCE() or HDP
invalidation.

[ ... ]

> +     for (int i =3D 0; i < NVE_SUB_SYSTEM__MAX; i++) {
> +             enum nve_subsystem_type type =3D i;
> +             const char *subsystem_name;
> +             const char *failure;
> +             uint32_t to_add =3D nve_subsys_queues(type, queues) & ~vins=
t->queues_up;
> +
> +             if (!to_add)
> +                     continue;
> +
> +             r =3D nve_v0_5_start_subsystem(vinst, type, to_add, &failur=
e);
> +             if (!r)
> +                     continue;
> +
> +             subsystem_name =3D amdgpu_nve_get_subsys_name(type);
> +             dev_err(adev->dev,
> +                     "%s subsystem failed to %s (%d); stopping rings for=
 upper-layer escalation\n",
> +                     subsystem_name, failure, r);
> +             if (!wake)
> +                     nve_v0_5_stop_rings_for_subsystem(vinst, type);
> +             ret =3D r;
> +     }

[Severity: Low]
Should this loop and nve_v0_5_start_subsystem() bail out on -ETIMEDOUT
instead of continuing to poll a hung command queue?

Unlike nve_v0_5_stop(), which stops issuing commands once a command times
out, nve_v0_5_start_subsystem() still submits HW_INIT after
nve_enable_logging() returns -ETIMEDOUT, and this loop keeps iterating
through DSS, ESS, and VPP.  Every multi-subsystem caller aborts the whole
instance on error anyway, so this stacks 3 seconds (or up to 6 seconds
with amdgpu_nvefw_log) of synchronous polling while holding reset_mutex.

[ ... ]

> +static int nve_v0_5_full_gate(struct amdgpu_nve_inst *vinst)
> +{
> +     int ret, r;
> +
> +     lockdep_assert_held(&vinst->reset_mutex);
> +
> +     /* A clock-only gate keeps the queues: skip only when nothing is bo=
oted. */
> +     if (vinst->cur_state =3D=3D AMD_PG_STATE_GATE && !vinst->subsys_up)
> +             return 0;
> +
> +     ret =3D nve_v0_5_stop(vinst);
> +     r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
> +     /* Queues are gone even if power-off failed: next power-on starts c=
old. */
> +     WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
> +
> +     return ret ? ret : r;
> +}

[Severity: Medium]
Can nve_v0_5_full_gate() call nve_v0_5_stop() while some engine slices are
already powered off on NVE 0.5.1?

During staggered idle gating, amdgpu_nve_idle_release() turns off an idle
slice (such as AMD_NVE_SLICE_ENC while DEC stays busy) via
amdgpu_nve_pg_release() without clearing vinst->subsys_up or
vinst->queues_up.  When the last active slice later goes idle,
nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly without
powering those slices back on first (unlike nve_v0_5_hw_fini()), sending
DISABLE_LOG and REMOVE_QUEUE to a clock-gated subsystem and risking a
1-second stall under reset_mutex and reset_domain->sem.

[ ... ]

> +     ret =3D nve_v0_5_cold_init(vinst);
> +     if (ret)
> +             return ret;
> +
> +     ret =3D nve_v0_5_start(vinst, true, queues);
> +     if (ret) {
> +             nve_v0_5_abort_start(vinst);
> +             return ret;
> +     }

[Severity: High]
Can nve_v0_5_cold_init() race with a concurrent amdgpu_ring_alloc() on a
peer ring during wake-up from idle power-gating?

amdgpu_ring_alloc() sets ring->wptr_old =3D ring->wptr before calling
ring->funcs->begin_use(), which is where vinst->reset_mutex is acquired:

CPU0 (ring q1)                    CPU1 (ring q2)
amdgpu_nve_ring_begin_use()       amdgpu_ring_alloc(&ring[q2])
  lock(reset_mutex)                 ring->wptr_old =3D ring->wptr;
  nve_v0_5_cold_init()              amdgpu_nve_ring_begin_use()
    nve_v0_5_init_ring_ctx(q2)
      ring->wptr =3D 0;  <-- data race on wptr / wptr_old
      ring->wptr_old =3D 0;

Because nve_v0_5_cold_init() resets every active ring's wptr, wptr_old,
and ring buffer without stopping peer schedulers, concurrent multi-queue
wake-up on NVE 0.5.1 (or after a failed reset on NVE 0.5.0) races directly
with amdgpu_ring_alloc() on the other queues.

[ ... ]

> +     if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +             return 0;

[Severity: Low]
Should nve_v0_5_set_pg_state_clk_only() check whether the requested queues
are actually up in vinst->queues_up before returning 0?

If nve_v0_5_reset_queue() fails after clearing BIT(q) from queues_up, it
releases reset_mutex while cur_state is still AMD_PG_STATE_UNGATE.  A
concurrent direct IB test entering amdgpu_nve_ring_begin_use() before
nve_v0_5_reset_instance() takes over will get 0 back here and submit to a
queue that is not added in firmware, causing a timeout.

[ ... ]

> +static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32_t =
inst,
> +                                struct nve_sched_cmd_ring_ctx *ring_ctx)
> +{
> +     struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[inst];
> +     uint32_t fw_off =3D READ_ONCE(ring_ctx->enable_doorbell_offset);
> +     uint32_t mask =3D READ_ONCE(ring_ctx->enable_doorbell_mask);
> +     unsigned long flags;
> +     uint32_t off, val;
> +
> +     if (!fw_off || !mask)
> +             return;
> +
> +     off =3D (fw_off - NVE_FW_DOORBELL_SET_BASE) >> 2;
> +     if (off >=3D NVE_DOORBELL_REGISTERS) {
> +             dev_err_once(adev->dev, "NVE: bad doorbell offset 0x%x\n", =
fw_off);
> +             return;
> +     }
> +
> +     spin_lock_irqsave(&vinst->doorbell_lock, flags);
> +     val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, of=
f);
> +     WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +                         val | mask);
> +     spin_unlock_irqrestore(&vinst->doorbell_lock, flags);
> +}

[Severity: High]
Can RREG32_SOC15_OFFSET() / WREG32_SOC15_OFFSET() sleep here while
vinst->doorbell_lock is held with IRQs disabled?

Under SR-IOV runtime, these non-NO_KIQ accessors route through
amdgpu_device_rreg()/wreg() -> amdgpu_kiq_rreg()/wreg(), which calls
amdgpu_mes_rreg()/wreg() (taking mes->mutex_hidden) or executes msleep(),
causing a sleep-in-atomic bug on every NVE submission.

Separately, doorbell_lock is never acquired in interrupt context, so
disabling local IRQs around a synchronous PCIe MMIO read-modify-write is
unnecessary; converting doorbell_lock to a mutex (or using NO_KIQ
accessors if safe) and caching the validated doorbell offset and mask
after nve_add_queue() would also avoid two uncached VRAM reads per
submission.

[ ... ]

> +     /* Before reset_mutex: a run-job worker can wait for it in begin_us=
e. */
> +     for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +             if (nve_v0_5_queue_active(j))
> +                     drm_sched_wqueue_stop(&vinst->ring[j].sched);
> +     }
> +
> +     mutex_lock(&vinst->reset_mutex);
> +
> +     /* Jobs that bypass the schedulers wait on reset_mutex until the qu=
eues are back. */
> +     WRITE_ONCE(vinst->gated, true);
> +
> +     r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
> +     if (r) {
> +             dev_err(adev->dev, "reset: power off failed (%d)\n", r);
> +             goto unlock;
> +     }
> +
> +     r =3D nve_v0_5_cold_init(vinst);
> +     if (r) {
> +             dev_err(adev->dev, "reset: image reload failed (%d)\n", r);
> +             goto unlock;
> +     }
> +
> +     r =3D nve_v0_5_start(vinst, false, NVE_V0_5_ACTIVE_QUEUES);
> +     if (r) {
> +             dev_err(adev->dev, "reset: cold init failed (%d)\n", r);
> +             goto unlock;
> +     }

[Severity: Medium]
Can passing wake =3D false to nve_v0_5_start() while holding
vinst->reset_mutex cause an AB-BA deadlock with sched->work_run_job?

On subsystem failure, wake =3D false calls nve_v0_5_stop_rings_for_subsyste=
m()
-> drm_sched_wqueue_stop() -> cancel_work_sync(&sched->work_run_job) under
vinst->reset_mutex, inverting the lock order from amdgpu_nve_ring_begin_use=
():

CPU0                              CPU1
----                              ----
lock(&vinst->reset_mutex)
                                  work_run_job (running)
cancel_work_sync(work_run_job)
                                  lock(&vinst->reset_mutex)

 *** DEADLOCK ***

CPU0: nve_v0_5_reset_instance() -> nve_v0_5_start(..., false, ...)
      -> nve_v0_5_stop_rings_for_subsystem() -> drm_sched_wqueue_stop()
CPU1: drm_sched_run_job_work() -> amdgpu_job_run() -> amdgpu_ib_schedule()
      -> amdgpu_nve_ring_begin_use()

Because nve_v0_5_reset_instance() does not hold adev->reset_domain->sem,
amdgpu_debugfs_test_ib_show() or PCI resume can call
drm_sched_wqueue_start() while reset_mutex is held (and
drm_sched_run_job_queue() can also enqueue work_run_job across
drm_sched_wqueue_stop()).  Passing wake =3D true avoids the lock inversion
since nve_v0_5_reset_instance() already stops all active rings before
locking and leaves them stopped on error.

> +     /* The queue tests below go through begin_use: take its fast path. =
*/
> +     WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
> +     /* Pairs with smp_load_acquire() of ->gated. */
> +     smp_store_release(&vinst->gated, false);
> +
> +     /* Queues are wiped: fail stale fences before validation IBs signal=
 them. */
> +     for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +             if (nve_v0_5_queue_active(j))
> +                     amdgpu_fence_driver_force_completion(&vinst->ring[j=
], guilty);
> +     }
> +
> +     for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +             /* Skip rings that failed their boot IB test. */
> +             if (!nve_v0_5_queue_active(j) || !vinst->ring[j].sched.read=
y)
> +                     continue;
> +             r =3D nve_v0_5_validate_queue(&vinst->ring[j]);
> +             if (r) {
> +                     dev_err(adev->dev, "reset: queue %d validation fail=
ed (%d)\n",
> +                             j, r);
> +                     goto unlock;
> +             }
> +     }
> +
> +unlock:
> +     if (!r) {
> +             for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +                     if (nve_v0_5_queue_active(j))
> +                             drm_sched_wqueue_start(&vinst->ring[j].sche=
d);
> +             }

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with
amdgpu_debugfs_test_ib_show() on the same rings?

amdgpu_job_timedout() calls amdgpu_ring_reset() without holding
adev->reset_domain->sem, while amdgpu_debugfs_test_ib_show() holds
reset_domain->sem and submits direct IBs bypassing the schedulers:

CPU0 (reset)                      CPU1 (debugfs test_ib)
nve_v0_5_reset_instance()         amdgpu_debugfs_test_ib_show()
  smp_store_release(gated, false)   amdgpu_ib_ring_tests()
  amdgpu_fence_driver_force_...()     amdgpu_nve_ring_begin_use()
  nve_v0_5_validate_queue(ring)       amdgpu_ib_schedule(ring) <-- race

Earlier in nve_v0_5_reset_instance(), WRITE_ONCE(vinst->gated, true) also
leaves cur_state at AMD_PG_STATE_UNGATE without draining submit_cnt[], so
an in-flight direct IB can write into a ring being cleared by
nve_v0_5_cold_init() or ring the doorbell while slices are off; on
success, drm_sched_wqueue_start() also unpauses schedulers while debugfs
holds reset_domain->sem expecting them stopped.  nve_v0_5_reset_queue()
similarly leaves queues_up set during nve_reset_engine() and restores it
before force-completion and validation.

[ ... ]

> +static int nve_v0_5_hw_fini(struct amdgpu_ip_block *ip_block)
> +{
> +     struct amdgpu_device *adev =3D ip_block->adev;
> +     int i, r, ret =3D 0;
> +
> +     for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +             struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[i];
> +
> +             amdgpu_nve_cancel_idle_work(vinst);
> +             guard(mutex)(&vinst->reset_mutex);

[Severity: Medium]
Should nve_v0_5_hw_fini() clear ring->sched.ready on active NVE rings?

nve_v0_5_hw_init() sets ring->sched.ready =3D true, but nve_v0_5_hw_fini()
leaves it set.  During shutdown or PCI remove with an open DRM fd, queued
jobs pass the ring->sched.ready check in amdgpu_ib_schedule() and enter
amdgpu_nve_ring_begin_use(), which can trigger post-teardown SMU power-on
and MMIO writes, emit permanently unsignaled fences that leak runtime PM
references, or re-arm idle_work after it was cancelled.

> +             /* The stop commands run with every clock on. */
> +             if (vinst->subsys_up) {
> +                     r =3D amdgpu_nve_pg_power_switch_on(vinst, AMD_NVE_=
SLICE_ALL);
> +                     if (r)
> +                             dev_err(adev->dev, "NVE[%d]: clock on befor=
e stop failed (%d)\n",
> +                                     vinst->inst, r);
> +             }
> +
> +             r =3D nve_v0_5_full_gate(vinst);

[Severity: Medium]
If amdgpu_nve_pg_power_switch_on() fails on an idle clock-gated instance,
should nve_v0_5_hw_fini() skip nve_v0_5_stop() instead of falling through
into nve_v0_5_full_gate()?

On NVE 0.5.0, idle gating turns off AMD_NVE_SLICE_ALL while leaving
vinst->subsys_up non-zero.  If powering the slices back on fails here,
nve_v0_5_full_gate() calls nve_v0_5_stop() with AMD_NVE_SLICE_BASE still
powered off, tripping WARN_ON_ONCE(!(READ_ONCE(adev->nve.pg.slices) &
AMD_NVE_SLICE_BASE)) in nve_submit_cmd(), accessing unclocked MMIO
registers, stalling up to 1 second, and potentially masking the power-on
error.

[ ... ]

> +static int nve_v0_5_suspend(struct amdgpu_ip_block *ip_block)
> +{
> +     struct amdgpu_device *adev =3D ip_block->adev;
> +     int r, i;
> +
> +     /* Do not fail suspend or a GPU reset on a stop error. */
> +     r =3D nve_v0_5_hw_fini(ip_block);
> +     if (r)
> +             dev_warn(adev->dev, "NVE: stop failed (%d), left gated\n", =
r);
> +
> +     for (i =3D 0; i < adev->nve.num_inst; i++) {
> +             r =3D amdgpu_nve_suspend(ip_block->adev, i);
> +             if (r)
> +                     return r;
> +     }
> +
> +     return 0;
> +}
> +
> +/**
> + * nve_v0_5_resume - resume NVE block
> + *
> + * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
> + *
> + * Resume firmware and hw init NVE block
> + */
> +static int nve_v0_5_resume(struct amdgpu_ip_block *ip_block)
> +{
> +     struct amdgpu_device *adev =3D ip_block->adev;
> +     int r, i;
> +
> +     for (i =3D 0; i < adev->nve.num_inst; i++) {
> +             r =3D nve_v0_5_cold_init(&adev->nve.inst[i]);
> +             if (r)
> +                     return r;
> +     }
> +
> +     return nve_v0_5_hw_init(ip_block);
> +}

[Severity: Medium]
Can stale bits in adev->nve.pg.slices cause nve_v0_5_resume() to skip
powering NVE slices back on after a failed suspend or GPU reset?

When amdgpu_nve_pg_power_switch_off() fails during nve_v0_5_suspend(), it
restores the failed slice bits into adev->nve.pg.slices, while
smu_hw_init() and smu_resume() reset smu->nve_slices.on to 0 across GPU
reset or non-S0ix resume.  Because nve_v0_5_resume() never clears
adev->nve.pg.slices, amdgpu_nve_pg_power_switch_on() sees
(slices & ~pg->slices) =3D=3D 0 and returns without powering NVE on, leavin=
g
NVE unpowered during nve_v0_5_start_boot_sequence().

[ ... ]

> +     memset(&session_buf, 0, sizeof(session_buf));
> +     r =3D amdgpu_ib_get(ring->adev, NULL,
> +                       AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE +
> +                       AMDGPU_GPU_PAGE_SIZE,
> +                       AMDGPU_IB_POOL_DIRECT, &session_buf);
> +     if (r)
> +             return r;
> +
> +     ctx_gpu_addr =3D session_buf.gpu_addr;

[Severity: Medium]
Should ctx_gpu_addr here and sw_ctx_addr in nve_v0_5_enc_ring_test_ib()
use AMDGPU_GPU_PAGE_ALIGN()?

Both functions over-allocate their context buffers by AMDGPU_GPU_PAGE_SIZE
for page alignment, but AMDGPU_IB_POOL_DIRECT only guarantees 256-byte
alignment.  Passing the unaligned gpu_addr risks IB test failures or
misaligned firmware writes into adjacent direct-pool suballocations if
firmware expects 4 KiB page alignment, unlike nve_v0_5_dss_submit_msg()
which aligns ib_msg->gpu_addr.

--
Sashiko AI review * https://sashiko.dev/#/patchset/20261210192156.2354487-1=
-ruijing.dong@amd.com?part=3D6

--_000_MN0PR12MB5978E56FEFDDB195BB02B1D995532MN0PR12MB5978namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}
o\:* {behavior:url(#default#VML);}
w\:* {behavior:url(#default#VML);}
.shape {behavior:url(#default#VML);}
</style><![endif]--><style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Aptos;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
span.EmailStyle19
	{mso-style-type:personal-compose;
	font-family:"Times New Roman",serif;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"blue" vlink=3D"purple" style=3D"word-wrap:brea=
k-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Thanks for the review. Replies below.<br>
<br>
&gt; - [High] drm/amdgpu: missing HDP flushes and barriers for NVE v0.5 VRA=
M BO<br>
<br>
Correction to my earlier answer: this is about the driver's own CPU<br>
writes to the context BO, which the HDP_FLUSH ring command does not<br>
cover. Will be fixed in v4: an HDP flush after those writes and before<br>
the CMDQ_WPTR and doorbell writes, an HDP invalidate before the CPU reads<b=
r>
what the firmware wrote there, and READ_ONCE()/WRITE_ONCE() for the<br>
ring_ctx rptr/wptr.<br>
<br>
&gt; - [High] drm/amdgpu: sleep in atomic in nve_v0_5_ring_doorbell()<br>
<br>
SR-IOV VF is not part of this series.<br>
<br>
&gt; - [High] drm/amdgpu: nve_v0_5_cold_init() races with peer ring submit<=
br>
<br>
No ring is written while nve_v0_5_cold_init() runs: every ring write starts=
 after<br>
begin_use() returns, which is after the wake. Only ring-&gt;wptr_old is sav=
ed<br>
before begin_use(), and no NVE path reads it; amdgpu_ring_undo() is never<b=
r>
called on NVE rings.<br>
<br>
&gt; - [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released sl=
ices off<br>
<br>
Queue removal only updates the scheduler's own state, so it does not need<b=
r>
the released slice. Only the log disable does, and nve_disable_logging()<br=
>
sends it only when the nvefw_log debug parameter is set; its wait is<br>
bounded by a timeout.<br>
<br>
&gt; - [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failu=
re<br>
<br>
On NVE 0.5.0 this cannot fail in this series: its slice control is not<br>
part of it. On NVE 0.5.1 the base slice is on whenever subsys_up is set,<br=
>
so a failure only leaves a released DEC/ENC slice off, the full_gate case<b=
r>
above.<br>
<br>
&gt; - [Medium] drm/amdgpu: resource leaks on error paths in nve_v0_5_sw_in=
it()<br>
<br>
Will be fixed in v4: nve_v0_5_sw_init() will undo what it set up when it<br=
>
fails, because the core skips sw_fini after a failed sw_init.<br>
<br>
&gt; - [Medium] drm/amdgpu: leak of NVE firmware and pg.lock on early init =
failure<br>
<br>
The firmware part will be fixed in v4: a new early_fini will release it<br>
when sw_init did not run. mutex_destroy() is a debug check only; pg.lock<br=
>
holds no memory.<br>
<br>
&gt; - [Medium] drm/amdgpu: missing GPU page alignment in NVE DSS/ENC IB te=
sts<br>
<br>
The firmware needs only 256-byte alignment for these two context buffers,<b=
r>
which the direct IB pool gives. Only the DSS message buffer must be<br>
page-aligned, and nve_v0_5_dss_submit_msg() aligns it.<br>
<br>
&gt; - [Medium] drm/amdgpu: stale nve.pg.slices skips slice power-on on res=
ume<br>
<br>
Will be fixed in v4: nve_v0_5_resume() will clear the slice mask on a<br>
non-S0ix resume, as smu_resume() does.<br>
<br>
&gt; - [Medium] drm/amdgpu: NVE reset races with debugfs direct IB tests<br=
>
<br>
Not NVE specific: amdgpu_job_timedout() runs every per-queue reset without<=
br>
reset_domain-&gt;sem, so any queue reset can overlap the debugfs or<br>
delayed-init IB tests; amdgpu_vcn_ring_reset() stops, tests and restarts<br=
>
the rings of a VCN instance the same way. NVE stops all its schedulers<br>
first, and the validation IBs take the begin_use fast path on purpose,<br>
because they run with reset_mutex held.<br>
<br>
&gt; - [Medium] drm/amdgpu: nve_v0_5_hw_fini() leaves ring-&gt;sched.ready =
set after teardown<br>
<br>
Will be fixed in v4: hw_fini will clear sched.ready of the NVE rings, so a<=
br>
late job fails instead of waking the block; hw_init sets it again.<br>
<br>
&gt; - [Medium] drm/amdgpu: nve_v0_5_cold_init() races with ring emit after=
 ungate failure<br>
<br>
Valid, but only after a failed power-on, which is already an error path;<br=
>
on the normal path no ring is written while nve_v0_5_cold_init() runs. The =
damage<br>
stays in that queue's ring, and the timeout reset rebuilds it. VCN has the<=
br>
same window: amdgpu_vcn_ring_begin_use() ignores a failed power-up, and a<b=
r>
peer ring's vcn_v3_0_start() then re-programs every ring of the instance.<b=
r>
<br>
&gt; - [Medium] drm/amdgpu: AB-BA deadlock and ring races in nve_v0_5_reset=
_instance()<br>
<br>
Will be fixed in v4: nve_v0_5_reset_instance() will no longer stop rings wh=
ile it<br>
holds reset_mutex. It stops all schedulers before it takes the mutex and<br=
>
leaves them stopped on failure, so that second stop is not needed. The<br>
ring races are the IB test overlap answered above.<br>
<br>
&gt; - [Low] drm/amdgpu: NVE MMIO waits treat U32_MAX reads as success<br>
<br>
Will be fixed in v4: these three waits will fail with -EIO on an all-ones<b=
r>
read, like the boot wait.<br>
<br>
&gt; - [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips missing que=
ues<br>
<br>
Valid but narrow: it needs NVE 0.5.0 (its SMU and PSP support follows this<=
br>
series), an IB test from debugfs, and a queue reset that has just failed.<b=
r>
At worst that test IB times out; the instance reset then adds all queues.<b=
r>
<br>
&gt; - [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after=
 -ETIMEDOUT<br>
<br>
Valid, fault path only: it needs a hung scheduler at boot, resume or<br>
reset. Each further sub-system then adds one more command timeout before<br=
>
the same abort.<br>
<br>
Thanks,<br>
Ruijing<o:p></o:p></p>
<div class=3D"MsoNormal" align=3D"center" style=3D"text-align:center">
<hr size=3D"2" width=3D"98%" align=3D"center">
</div>
<div id=3D"x_divRplyFwdMsg">
<p class=3D"MsoNormal"><b><span style=3D"font-size:11.0pt;font-family:&quot=
;Calibri&quot;,sans-serif;color:black">From:</span></b><span style=3D"font-=
size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:black"> sashik=
o-bot@kernel.org &lt;sashiko-bot@kernel.org&gt;<br>
<b>Sent:</b> Thursday, 10 December 2026 19:47:58<br>
<b>To:</b> Dong, Ruijing &lt;Ruijing.Dong@amd.com&gt;; amd-gfx@lists.freede=
sktop.org &lt;amd-gfx@lists.freedesktop.org&gt;<br>
<b>Subject:</b> Re: [PATCH v3 6/9] drm/amdgpu: add NVE v0.5 IP block</span>=
<o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;<o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Thank you for your =
contribution! Sashiko AI review found 16 potential<br>
issues to consider:<br>
- [High] drm/amdgpu: missing HDP flushes and barriers for NVE v0.5 VRAM<br>
&nbsp; BO<br>
- [High] drm/amdgpu: sleep in atomic in nve_v0_5_ring_doorbell()<br>
- [High] drm/amdgpu: nve_v0_5_cold_init() races with peer ring submit<br>
- [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released<br>
&nbsp; slices off<br>
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failure<br=
>
- [Medium] drm/amdgpu: resource leaks on error paths in<br>
&nbsp; nve_v0_5_sw_init()<br>
- [Medium] drm/amdgpu: leak of NVE firmware and pg.lock on early init<br>
&nbsp; failure<br>
- [Medium] drm/amdgpu: missing GPU page alignment in NVE DSS/ENC IB<br>
&nbsp; tests<br>
- [Medium] drm/amdgpu: stale nve.pg.slices skips slice power-on on<br>
&nbsp; resume<br>
- [Medium] drm/amdgpu: NVE reset races with debugfs direct IB tests<br>
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() leaves ring-&gt;sched.ready set<b=
r>
&nbsp; after teardown<br>
- [Medium] drm/amdgpu: nve_v0_5_cold_init() races with ring emit after<br>
&nbsp; ungate failure<br>
- [Medium] drm/amdgpu: AB-BA deadlock and ring races in<br>
&nbsp; nve_v0_5_reset_instance()<br>
- [Low] drm/amdgpu: NVE MMIO waits treat U32_MAX reads as success<br>
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips missing<br>
&nbsp; queues<br>
- [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after<br>
&nbsp; -ETIMEDOUT<br>
--<br>
<br>
commit 6de845c73651519a82b43959df69107d9277c891<br>
Author: Ruijing Dong &lt;ruijing.dong@amd.com&gt;<br>
<br>
drm/amdgpu: add NVE v0.5 IP block<br>
<br>
This commit adds the NVE v0.5 IP block implementation, covering power and<b=
r>
reset sequencing, ring buffer and scheduler command queue helpers, and<br>
decode/encode/JPEG/VPP IB tests, and registers the NVE IP block type and<br=
>
interrupt client ID.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/a=
md/amdgpu/nve_v0_5.c<br>
&gt; new file mode 100644<br>
&gt; index 0000000000000..5dfd4f9163169<br>
&gt; --- /dev/null<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; nve_v0_5_check_queue_info();<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_pg_init(adev);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; adev-&gt;nve.set_power =3D nve_v0_5_set_powe=
r;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (i =3D 0; i &lt; adev-&gt;nve.num_inst; =
++i) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; adev-&gt;nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; r =3D amdgpu_nve_early_init(adev, i);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return r;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
<br>
[Severity: Medium]<br>
Does this leak adev-&gt;nve.fw and leave adev-&gt;nve.pg.lock undestroyed i=
f<br>
device initialization fails before nve_v0_5_sw_init() completes?<br>
<br>
If amdgpu_nve_early_init() fails, nve_v0_5_early_init() returns without<br>
calling amdgpu_nve_pg_fini().&nbsp; More broadly, if nve_v0_5_early_init()<=
br>
succeeds and a later IP block fails early_init or sw_init,<br>
amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() because status.sw is<br>
still false, and nve_v0_5_ip_funcs has no early_fini callback to release<br=
>
adev-&gt;nve.fw or destroy pg.lock.<br>
<br>
[ ... ]<br>
<br>
&gt; +static void nve_v0_5_init_ring_ctx(struct amdgpu_nve_inst *nve,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; enum nve_queue_type q)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct amdgpu_ring *ring =3D &amp;nve-&gt;ri=
ng[q];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct nve_sched_cmd_ring_ctx *ring_ctx =3D =
nve-&gt;cmd_ring_ctrl.ring_ctx[q].cpu_addr;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; nve-&gt;rb_frame_start_wptr[q] =3D 0;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;base_addr_lo =3D lower_32_bits(=
ring-&gt;gpu_addr);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;base_addr_hi =3D upper_32_bits(=
ring-&gt;gpu_addr);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;total_size_bytes =3D ring-&gt;r=
ing_size;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;block_size_bytes =3D NVE_RB_ALI=
GN_DW * sizeof(uint32_t);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;wptr =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;rptr =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* scheduler back-fills */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;enable_doorbell_offset =3D 0;<b=
r>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring_ctx-&gt;enable_doorbell_mask =3D 0;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring-&gt;wptr =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ring-&gt;wptr_old =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (ring-&gt;wptr_cpu_addr)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; *ring-&gt;wptr_cpu_addr =3D 0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_ring_clear_ring(ring);<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Can nve_v0_5_cold_init() wipe an active peer ring while it is mid-submissio=
n<br>
after an ungate failure?<br>
<br>
Each active NVE ring has its own drm_gpu_scheduler workqueue.&nbsp; If a ga=
ted<br>
instance fails set_pg_state(AMD_PG_STATE_UNGATE) on ring q1,<br>
amdgpu_nve_ring_begin_use() releases reset_mutex and returns void while<br>
leaving vinst-&gt;gated true, so amdgpu_ib_schedule() still runs on q1:<br>
<br>
CPU0 (ring q1)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1 (ring q2)<br>
amdgpu_ib_schedule()<br>
&nbsp; amdgpu_nve_ring_begin_use()<br>
&nbsp;&nbsp;&nbsp; set_pg_state(UNGATE) fails<br>
&nbsp;&nbsp;&nbsp; unlock(reset_mutex)<br>
&nbsp; nve_v0_5_ring_ib_begin()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_ring_begin_use(=
)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lock(reset_mut=
ex)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; nve_v0_5_cold_=
init()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; nv=
e_v0_5_init_ring_ctx(q1)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; ring-&gt;wptr =3D 0;&nbsp; &lt;-- corrupts q1<br>
&nbsp; nve_v0_5_close_frame()<br>
&nbsp; nve_v0_5_ring_set_wptr()<br>
<br>
Zeroing ring[q1].wptr and clearing ring[q1].ring mid-frame can trip<br>
WARN_ON_ONCE(total_dw &gt; NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and<=
br>
if CPU1's ungate succeeds before CPU0 commits, CPU0 can ring the doorbell<b=
r>
with a torn frame or leave ring_ctx[q1]-&gt;wptr non-zero for a later<br>
nve_add_queue().<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; r =3D amdgpu_nve_sw_init(adev, i);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return r;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; amdgpu_nve_setup_ucode(adev, i);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; adev-&gt;nve.inst[i].internal.data0 =3D mmUVD_GPCOM_VCPU_DATA0;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; adev-&gt;nve.inst[i].internal.data1 =3D mmUVD_GPCOM_VCPU_DATA1;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; adev-&gt;nve.inst[i].internal.cmd =3D mmUVD_GPCOM_VCPU_CMD;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; for (int q =3D 0; q &lt; NVE_QUEUE_TYPE__MAX; q++) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (!nve_v0_5_queue_act=
ive(q))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; continue;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ring =3D &amp;adev-&gt;=
nve.inst[i].ring[q];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ring-&gt;use_doorbell =
=3D false;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ring-&gt;vm_hub =3D AMD=
GPU_MMHUB0(0);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; snprintf(ring-&gt;name,=
 sizeof(ring-&gt;name), &quot;nve_%s_%u&quot;,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_queue_info[q].name, i);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; r =3D amdgpu_ring_init(=
adev, ring, 512, &amp;adev-&gt;nve.irq, i,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; AMDGPU_RING_PRIO_DEFAULT,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; &amp;adev-&gt;nve.inst[i].sched_score);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; return r;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; }<br>
<br>
[Severity: Medium]<br>
Do these error returns leak the kernel BOs, bounce buffers, and rings<br>
already initialized in nve_v0_5_sw_init()?<br>
<br>
amdgpu_device_ip_init() only sets status.sw =3D true after sw_init() return=
s<br>
0, so amdgpu_device_ip_fini() will not call nve_v0_5_sw_fini().&nbsp; If<br=
>
amdgpu_ring_init() fails on a later queue or amdgpu_nve_sw_init() fails on<=
br>
a later instance, previously allocated pinned kernel BOs (context.vcpu_bo,<=
br>
post_load_mem.vcpu_bo, ring BOs), debugfs log bounce buffers, and<br>
adev-&gt;nve.fw are never released.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; while (!(RREG32_SOC15(NVE, vinst-&gt;inst, m=
mNVE_SCHED_CMDQ_STATUS1) &amp;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; NVE_SCHED_CMDQ_STATUS1_READY) &amp;&amp; timeout--)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; usleep_range(1000, 2000);<br>
<br>
[Severity: Low]<br>
Can an all-ones (U32_MAX) MMIO read from a dropped PCIe link make<br>
nve_init_cmd_queue() return 0 as if the command queue were ready?<br>
<br>
Unlike nve_wait_sss_boot(), which explicitly rejects status1 =3D=3D U32_MAX=
<br>
with -EIO, this loop, nve_wait_sss_log_status(), and<br>
nve_disable_sss_logging() treat 0xffffffff as matching their status masks<b=
r>
and report success on a dead bus.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; pcmd-&gt;completion.fence_addr_lo =3D lower_=
32_bits(ctrl-&gt;fence_gpu_addr);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; pcmd-&gt;completion.fence_addr_hi =3D upper_=
32_bits(ctrl-&gt;fence_gpu_addr);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; fence_val =3D ++ctrl-&gt;fence_seq;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; pcmd-&gt;completion.fence_value_lo =3D lower=
_32_bits(fence_val);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; pcmd-&gt;completion.fence_value_hi =3D upper=
_32_bits(fence_val);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ctrl-&gt;wptr =3D (ctrl-&gt;wptr + 1) % AMDG=
PU_NVE_SCHED_QUEUE_SIZE;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; WREG32_SOC15(NVE, vinst-&gt;inst, mmNVE_SCHE=
D_CMDQ_WPTR,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ctrl-&gt;wptr * sizeof(struct nve_sched_c=
md));<br>
<br>
[Severity: High]<br>
Are mb() and amdgpu_device_flush_hdp(adev, NULL) missing before notifying<b=
r>
firmware of writes to the VRAM-backed context BO?<br>
<br>
amdgpu_nve_sw_init() allocates vinst-&gt;context.vcpu_bo with<br>
AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT, which places the scheduler<=
br>
command ring, completion fence, log headers, and per-queue ring_ctx in<br>
VRAM behind HDP.&nbsp; On dGPUs, passthrough APUs, or non-x86_64 hosts, MMI=
O<br>
writes do not flush the HDP write buffer, so firmware can read stale pcmd<b=
r>
entries here (or stale ring_ctx-&gt;wptr in nve_v0_5_ring_set_wptr(), which=
<br>
also lacks WRITE_ONCE(), as well as stale fence/log setup in<br>
nve_init_cmd_queue() and nve_enable_logging()), causing boot timeouts or<br=
>
missed doorbells.<br>
<br>
On the read side, nve_wait_cmd_completion() polls *fence_addr without<br>
amdgpu_device_invalidate_hdp(adev, NULL) or dma_rmb(), and<br>
nve_v0_5_ring_get_rptr() reads ring_ctx-&gt;rptr without READ_ONCE() or HDP=
<br>
invalidation.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (int i =3D 0; i &lt; NVE_SUB_SYSTEM__MAX=
; i++) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; enum nve_subsystem_type type =3D i;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; const char *subsystem_name;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; const char *failure;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; uint32_t to_add =3D nve_subsys_queues(type, queues) &amp; ~vinst-&gt;qu=
eues_up;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (!to_add)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; continue;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; r =3D nve_v0_5_start_subsystem(vinst, type, to_add, &amp;failure);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (!r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; continue;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; subsystem_name =3D amdgpu_nve_get_subsys_name(type);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_err(adev-&gt;dev,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;%s subsystem fail=
ed to %s (%d); stopping rings for upper-layer escalation\n&quot;,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; subsystem_name, failure=
, r);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (!wake)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; nve_v0_5_stop_rings_for=
_subsystem(vinst, type);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; ret =3D r;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
<br>
[Severity: Low]<br>
Should this loop and nve_v0_5_start_subsystem() bail out on -ETIMEDOUT<br>
instead of continuing to poll a hung command queue?<br>
<br>
Unlike nve_v0_5_stop(), which stops issuing commands once a command times<b=
r>
out, nve_v0_5_start_subsystem() still submits HW_INIT after<br>
nve_enable_logging() returns -ETIMEDOUT, and this loop keeps iterating<br>
through DSS, ESS, and VPP.&nbsp; Every multi-subsystem caller aborts the wh=
ole<br>
instance on error anyway, so this stacks 3 seconds (or up to 6 seconds<br>
with amdgpu_nvefw_log) of synchronous polling while holding reset_mutex.<br=
>
<br>
[ ... ]<br>
<br>
&gt; +static int nve_v0_5_full_gate(struct amdgpu_nve_inst *vinst)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int ret, r;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; lockdep_assert_held(&amp;vinst-&gt;reset_mut=
ex);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* A clock-only gate keeps the queues: skip =
only when nothing is booted. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (vinst-&gt;cur_state =3D=3D AMD_PG_STATE_=
GATE &amp;&amp; !vinst-&gt;subsys_up)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return 0;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ret =3D nve_v0_5_stop(vinst);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D amdgpu_nve_pg_power_switch_off(vinst, =
AMD_NVE_SLICE_ALL);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Queues are gone even if power-off failed:=
 next power-on starts cold. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; WRITE_ONCE(vinst-&gt;cur_state, AMD_PG_STATE=
_GATE);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return ret ? ret : r;<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Can nve_v0_5_full_gate() call nve_v0_5_stop() while some engine slices are<=
br>
already powered off on NVE 0.5.1?<br>
<br>
During staggered idle gating, amdgpu_nve_idle_release() turns off an idle<b=
r>
slice (such as AMD_NVE_SLICE_ENC while DEC stays busy) via<br>
amdgpu_nve_pg_release() without clearing vinst-&gt;subsys_up or<br>
vinst-&gt;queues_up.&nbsp; When the last active slice later goes idle,<br>
nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly without<b=
r>
powering those slices back on first (unlike nve_v0_5_hw_fini()), sending<br=
>
DISABLE_LOG and REMOVE_QUEUE to a clock-gated subsystem and risking a<br>
1-second stall under reset_mutex and reset_domain-&gt;sem.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ret =3D nve_v0_5_cold_init(vinst);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (ret)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return ret;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ret =3D nve_v0_5_start(vinst, true, queues);=
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (ret) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nve_v0_5_abort_start(vinst);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return ret;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
<br>
[Severity: High]<br>
Can nve_v0_5_cold_init() race with a concurrent amdgpu_ring_alloc() on a<br=
>
peer ring during wake-up from idle power-gating?<br>
<br>
amdgpu_ring_alloc() sets ring-&gt;wptr_old =3D ring-&gt;wptr before calling=
<br>
ring-&gt;funcs-&gt;begin_use(), which is where vinst-&gt;reset_mutex is acq=
uired:<br>
<br>
CPU0 (ring q1)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1 (ring q2)<br>
amdgpu_nve_ring_begin_use()&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_ring=
_alloc(&amp;ring[q2])<br>
&nbsp; lock(reset_mutex)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ring-&gt;wptr_old =3D ring-&g=
t;wptr;<br>
&nbsp; nve_v0_5_cold_init()&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_ring_begin_use()<br>
&nbsp;&nbsp;&nbsp; nve_v0_5_init_ring_ctx(q2)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ring-&gt;wptr =3D 0;&nbsp; &lt;-- data race =
on wptr / wptr_old<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ring-&gt;wptr_old =3D 0;<br>
<br>
Because nve_v0_5_cold_init() resets every active ring's wptr, wptr_old,<br>
and ring buffer without stopping peer schedulers, concurrent multi-queue<br=
>
wake-up on NVE 0.5.1 (or after a failed reset on NVE 0.5.0) races directly<=
br>
with amdgpu_ring_alloc() on the other queues.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (vinst-&gt;cur_state =3D=3D AMD_PG_STATE_=
UNGATE)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return 0;<br>
<br>
[Severity: Low]<br>
Should nve_v0_5_set_pg_state_clk_only() check whether the requested queues<=
br>
are actually up in vinst-&gt;queues_up before returning 0?<br>
<br>
If nve_v0_5_reset_queue() fails after clearing BIT(q) from queues_up, it<br=
>
releases reset_mutex while cur_state is still AMD_PG_STATE_UNGATE.&nbsp; A<=
br>
concurrent direct IB test entering amdgpu_nve_ring_begin_use() before<br>
nve_v0_5_reset_instance() takes over will get 0 back here and submit to a<b=
r>
queue that is not added in firmware, causing a timeout.<br>
<br>
[ ... ]<br>
<br>
&gt; +static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32=
_t inst,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct nve_sched_cmd_ring_ctx *r=
ing_ctx)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct amdgpu_nve_inst *vinst =3D &amp;adev-=
&gt;nve.inst[inst];<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; uint32_t fw_off =3D READ_ONCE(ring_ctx-&gt;e=
nable_doorbell_offset);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; uint32_t mask =3D READ_ONCE(ring_ctx-&gt;ena=
ble_doorbell_mask);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; unsigned long flags;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; uint32_t off, val;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (!fw_off || !mask)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; off =3D (fw_off - NVE_FW_DOORBELL_SET_BASE) =
&gt;&gt; 2;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (off &gt;=3D NVE_DOORBELL_REGISTERS) {<br=
>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_err_once(adev-&gt;dev, &quot;NVE: bad doorbell offset 0x%x\n&quot;,=
 fw_off);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; spin_lock_irqsave(&amp;vinst-&gt;doorbell_lo=
ck, flags);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE=
_SCHED_DOORBELL_SET, off);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_D=
OORBELL_SET, off,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
 val | mask);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; spin_unlock_irqrestore(&amp;vinst-&gt;doorbe=
ll_lock, flags);<br>
&gt; +}<br>
<br>
[Severity: High]<br>
Can RREG32_SOC15_OFFSET() / WREG32_SOC15_OFFSET() sleep here while<br>
vinst-&gt;doorbell_lock is held with IRQs disabled?<br>
<br>
Under SR-IOV runtime, these non-NO_KIQ accessors route through<br>
amdgpu_device_rreg()/wreg() -&gt; amdgpu_kiq_rreg()/wreg(), which calls<br>
amdgpu_mes_rreg()/wreg() (taking mes-&gt;mutex_hidden) or executes msleep()=
,<br>
causing a sleep-in-atomic bug on every NVE submission.<br>
<br>
Separately, doorbell_lock is never acquired in interrupt context, so<br>
disabling local IRQs around a synchronous PCIe MMIO read-modify-write is<br=
>
unnecessary; converting doorbell_lock to a mutex (or using NO_KIQ<br>
accessors if safe) and caching the validated doorbell offset and mask<br>
after nve_add_queue() would also avoid two uncached VRAM reads per<br>
submission.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Before reset_mutex: a run-job worker can =
wait for it in begin_use. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (j =3D 0; j &lt; NVE_QUEUE_TYPE__MAX; j+=
+) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (nve_v0_5_queue_active(j))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; drm_sched_wqueue_stop(&=
amp;vinst-&gt;ring[j].sched);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; mutex_lock(&amp;vinst-&gt;reset_mutex);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Jobs that bypass the schedulers wait on r=
eset_mutex until the queues are back. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; WRITE_ONCE(vinst-&gt;gated, true);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D amdgpu_nve_pg_power_switch_off(vinst, =
AMD_NVE_SLICE_ALL);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_err(adev-&gt;dev, &quot;reset: power off failed (%d)\n&quot;, r);<b=
r>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; goto unlock;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D nve_v0_5_cold_init(vinst);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_err(adev-&gt;dev, &quot;reset: image reload failed (%d)\n&quot;, r)=
;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; goto unlock;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D nve_v0_5_start(vinst, false, NVE_V0_5_=
ACTIVE_QUEUES);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_err(adev-&gt;dev, &quot;reset: cold init failed (%d)\n&quot;, r);<b=
r>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; goto unlock;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
<br>
[Severity: Medium]<br>
Can passing wake =3D false to nve_v0_5_start() while holding<br>
vinst-&gt;reset_mutex cause an AB-BA deadlock with sched-&gt;work_run_job?<=
br>
<br>
On subsystem failure, wake =3D false calls nve_v0_5_stop_rings_for_subsyste=
m()<br>
-&gt; drm_sched_wqueue_stop() -&gt; cancel_work_sync(&amp;sched-&gt;work_ru=
n_job) under<br>
vinst-&gt;reset_mutex, inverting the lock order from amdgpu_nve_ring_begin_=
use():<br>
<br>
CPU0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1<br>
----&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; ----<br>
lock(&amp;vinst-&gt;reset_mutex)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; work_run_job (running)<br>
cancel_work_sync(work_run_job)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lock(&amp;vinst-&gt;reset_=
mutex)<br>
<br>
&nbsp;*** DEADLOCK ***<br>
<br>
CPU0: nve_v0_5_reset_instance() -&gt; nve_v0_5_start(..., false, ...)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -&gt; nve_v0_5_stop_rings_for_subsystem() -&=
gt; drm_sched_wqueue_stop()<br>
CPU1: drm_sched_run_job_work() -&gt; amdgpu_job_run() -&gt; amdgpu_ib_sched=
ule()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -&gt; amdgpu_nve_ring_begin_use()<br>
<br>
Because nve_v0_5_reset_instance() does not hold adev-&gt;reset_domain-&gt;s=
em,<br>
amdgpu_debugfs_test_ib_show() or PCI resume can call<br>
drm_sched_wqueue_start() while reset_mutex is held (and<br>
drm_sched_run_job_queue() can also enqueue work_run_job across<br>
drm_sched_wqueue_stop()).&nbsp; Passing wake =3D true avoids the lock inver=
sion<br>
since nve_v0_5_reset_instance() already stops all active rings before<br>
locking and leaves them stopped on error.<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* The queue tests below go through begin_us=
e: take its fast path. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; WRITE_ONCE(vinst-&gt;cur_state, AMD_PG_STATE=
_UNGATE);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Pairs with smp_load_acquire() of -&gt;gat=
ed. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; smp_store_release(&amp;vinst-&gt;gated, fals=
e);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Queues are wiped: fail stale fences befor=
e validation IBs signal them. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (j =3D 0; j &lt; NVE_QUEUE_TYPE__MAX; j+=
+) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (nve_v0_5_queue_active(j))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_fence_driver_for=
ce_completion(&amp;vinst-&gt;ring[j], guilty);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (j =3D 0; j &lt; NVE_QUEUE_TYPE__MAX; j+=
+) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; /* Skip rings that failed their boot IB test. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (!nve_v0_5_queue_active(j) || !vinst-&gt;ring[j].sched.ready)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; continue;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; r =3D nve_v0_5_validate_queue(&amp;vinst-&gt;ring[j]);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (r) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; dev_err(adev-&gt;dev, &=
quot;reset: queue %d validation failed (%d)\n&quot;,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; j, r);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto unlock;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; }<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +unlock:<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (!r) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; for (j =3D 0; j &lt; NVE_QUEUE_TYPE__MAX; j++) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (nve_v0_5_queue_acti=
ve(j))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; drm_sched_wqueue_start(&amp;vinst-&gt;ring[j].sche=
d);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; }<br>
<br>
[Severity: Medium]<br>
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with<br>
amdgpu_debugfs_test_ib_show() on the same rings?<br>
<br>
amdgpu_job_timedout() calls amdgpu_ring_reset() without holding<br>
adev-&gt;reset_domain-&gt;sem, while amdgpu_debugfs_test_ib_show() holds<br=
>
reset_domain-&gt;sem and submits direct IBs bypassing the schedulers:<br>
<br>
CPU0 (reset)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1 (debug=
fs test_ib)<br>
nve_v0_5_reset_instance()&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; a=
mdgpu_debugfs_test_ib_show()<br>
&nbsp; smp_store_release(gated, false)&nbsp;&nbsp; amdgpu_ib_ring_tests()<b=
r>
&nbsp; amdgpu_fence_driver_force_...()&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_r=
ing_begin_use()<br>
&nbsp; nve_v0_5_validate_queue(ring)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; am=
dgpu_ib_schedule(ring) &lt;-- race<br>
<br>
Earlier in nve_v0_5_reset_instance(), WRITE_ONCE(vinst-&gt;gated, true) als=
o<br>
leaves cur_state at AMD_PG_STATE_UNGATE without draining submit_cnt[], so<b=
r>
an in-flight direct IB can write into a ring being cleared by<br>
nve_v0_5_cold_init() or ring the doorbell while slices are off; on<br>
success, drm_sched_wqueue_start() also unpauses schedulers while debugfs<br=
>
holds reset_domain-&gt;sem expecting them stopped.&nbsp; nve_v0_5_reset_que=
ue()<br>
similarly leaves queues_up set during nve_reset_engine() and restores it<br=
>
before force-completion and validation.<br>
<br>
[ ... ]<br>
<br>
&gt; +static int nve_v0_5_hw_fini(struct amdgpu_ip_block *ip_block)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct amdgpu_device *adev =3D ip_block-&gt;=
adev;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int i, r, ret =3D 0;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (i =3D 0; i &lt; adev-&gt;nve.num_inst; =
++i) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; struct amdgpu_nve_inst *vinst =3D &amp;adev-&gt;nve.inst[i];<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; amdgpu_nve_cancel_idle_work(vinst);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; guard(mutex)(&amp;vinst-&gt;reset_mutex);<br>
<br>
[Severity: Medium]<br>
Should nve_v0_5_hw_fini() clear ring-&gt;sched.ready on active NVE rings?<b=
r>
<br>
nve_v0_5_hw_init() sets ring-&gt;sched.ready =3D true, but nve_v0_5_hw_fini=
()<br>
leaves it set.&nbsp; During shutdown or PCI remove with an open DRM fd, que=
ued<br>
jobs pass the ring-&gt;sched.ready check in amdgpu_ib_schedule() and enter<=
br>
amdgpu_nve_ring_begin_use(), which can trigger post-teardown SMU power-on<b=
r>
and MMIO writes, emit permanently unsignaled fences that leak runtime PM<br=
>
references, or re-arm idle_work after it was cancelled.<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; /* The stop commands run with every clock on. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (vinst-&gt;subsys_up) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; r =3D amdgpu_nve_pg_pow=
er_switch_on(vinst, AMD_NVE_SLICE_ALL);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; dev_err(adev-&gt;dev, &quot;NVE[%d]: clock on befo=
re stop failed (%d)\n&quot;,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vi=
nst-&gt;inst, r);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; r =3D nve_v0_5_full_gate(vinst);<br>
<br>
[Severity: Medium]<br>
If amdgpu_nve_pg_power_switch_on() fails on an idle clock-gated instance,<b=
r>
should nve_v0_5_hw_fini() skip nve_v0_5_stop() instead of falling through<b=
r>
into nve_v0_5_full_gate()?<br>
<br>
On NVE 0.5.0, idle gating turns off AMD_NVE_SLICE_ALL while leaving<br>
vinst-&gt;subsys_up non-zero.&nbsp; If powering the slices back on fails he=
re,<br>
nve_v0_5_full_gate() calls nve_v0_5_stop() with AMD_NVE_SLICE_BASE still<br=
>
powered off, tripping WARN_ON_ONCE(!(READ_ONCE(adev-&gt;nve.pg.slices) &amp=
;<br>
AMD_NVE_SLICE_BASE)) in nve_submit_cmd(), accessing unclocked MMIO<br>
registers, stalling up to 1 second, and potentially masking the power-on<br=
>
error.<br>
<br>
[ ... ]<br>
<br>
&gt; +static int nve_v0_5_suspend(struct amdgpu_ip_block *ip_block)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct amdgpu_device *adev =3D ip_block-&gt;=
adev;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int r, i;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Do not fail suspend or a GPU reset on a s=
top error. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D nve_v0_5_hw_fini(ip_block);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_warn(adev-&gt;dev, &quot;NVE: stop failed (%d), left gated\n&quot;,=
 r);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (i =3D 0; i &lt; adev-&gt;nve.num_inst; =
i++) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; r =3D amdgpu_nve_suspend(ip_block-&gt;adev, i);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return r;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
&gt; +}<br>
&gt; +<br>
&gt; +/**<br>
&gt; + * nve_v0_5_resume - resume NVE block<br>
&gt; + *<br>
&gt; + * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.<br=
>
&gt; + *<br>
&gt; + * Resume firmware and hw init NVE block<br>
&gt; + */<br>
&gt; +static int nve_v0_5_resume(struct amdgpu_ip_block *ip_block)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct amdgpu_device *adev =3D ip_block-&gt;=
adev;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int r, i;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (i =3D 0; i &lt; adev-&gt;nve.num_inst; =
i++) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; r =3D nve_v0_5_cold_init(&amp;adev-&gt;nve.inst[i]);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return r;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return nve_v0_5_hw_init(ip_block);<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Can stale bits in adev-&gt;nve.pg.slices cause nve_v0_5_resume() to skip<br=
>
powering NVE slices back on after a failed suspend or GPU reset?<br>
<br>
When amdgpu_nve_pg_power_switch_off() fails during nve_v0_5_suspend(), it<b=
r>
restores the failed slice bits into adev-&gt;nve.pg.slices, while<br>
smu_hw_init() and smu_resume() reset smu-&gt;nve_slices.on to 0 across GPU<=
br>
reset or non-S0ix resume.&nbsp; Because nve_v0_5_resume() never clears<br>
adev-&gt;nve.pg.slices, amdgpu_nve_pg_power_switch_on() sees<br>
(slices &amp; ~pg-&gt;slices) =3D=3D 0 and returns without powering NVE on,=
 leaving<br>
NVE unpowered during nve_v0_5_start_boot_sequence().<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; memset(&amp;session_buf, 0, sizeof(session_b=
uf));<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D amdgpu_ib_get(ring-&gt;adev, NULL,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; AMDGPU_NVE_=
DEC_CONTEXT_BUF_SIZE +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; AMDGPU_GPU_=
PAGE_SIZE,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; AMDGPU_IB_P=
OOL_DIRECT, &amp;session_buf);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return r;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ctx_gpu_addr =3D session_buf.gpu_addr;<br>
<br>
[Severity: Medium]<br>
Should ctx_gpu_addr here and sw_ctx_addr in nve_v0_5_enc_ring_test_ib()<br>
use AMDGPU_GPU_PAGE_ALIGN()?<br>
<br>
Both functions over-allocate their context buffers by AMDGPU_GPU_PAGE_SIZE<=
br>
for page alignment, but AMDGPU_IB_POOL_DIRECT only guarantees 256-byte<br>
alignment.&nbsp; Passing the unaligned gpu_addr risks IB test failures or<b=
r>
misaligned firmware writes into adjacent direct-pool suballocations if<br>
firmware expects 4 KiB page alignment, unlike nve_v0_5_dss_submit_msg()<br>
which aligns ib_msg-&gt;gpu_addr.<br>
<br>
-- <br>
Sashiko AI review &middot; <a href=3D"https://sashiko.dev/#/patchset/202612=
10192156.2354487-1-ruijing.dong@amd.com?part=3D6">
https://sashiko.dev/#/patchset/20261210192156.2354487-1-ruijing.dong@amd.co=
m?part=3D6</a><o:p></o:p></span></p>
</div>
</body>
</html>

--_000_MN0PR12MB5978E56FEFDDB195BB02B1D995532MN0PR12MB5978namp_--
