Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C8D606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FwcNa90x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9199F10EA28;
	Sun, 13 Dec 2026 20:01:30 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010059.outbound.protection.outlook.com [52.101.201.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DED710EA28
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:01:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CwIx6zTRd3X7Ujh1IlUYvVQ9pg5o+j7Zzc9ODusNqBqc8y2BpcT4odbaEB0R2A9VCD488yk4P32/JtmB/VK3RP2LHiJbr2p7IkMtrJ4GIO0o9RNGQb6dhB1Mw81PxOQa2gIkKZbobq8C9H23HtmX+nejqdgpUOFQMc4BJ2yybkBXx+7sabpsBUaYwKbLp3SPu4C4BWC6FyZHbWNUbC7bDUPwLmpBxzxWcpm+8q8bYEdlqz+TituewLH/JU2f8Q0GEsz7oOLx/clv1C9fTE19G+E0jgjr/j5N9p2W9rWapbVa6dK+TxzFzSOGh4YNEXwGIVWBMRfS2k80UxxiRUxJWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yODUiJDIKb6/jql6waR/GbEtnG0ap615UUoEgXcJUQU=;
 b=QrKfcdqKC61Tfa+npTvXs+5jxRWsIL3iOi6xENXT5Mb8zwo3964U/3oiQpeB24OyB+jrUn//+Jr5gF9HiCbwEXzqCcdF+334j0UDe3uUWPR3BOMtBNtUSPZ6XTof43RUXzod5z3D9mLiVJAXO07cOyvbiovMFGEqK+AqhuUx2wUVLxJAD5PNsMrpHWUIQhCX3ZiQklq4Uy17ZCVRghLgRUN4S2yWxibVLJNl1SuF3JBR7mMK0pTXty4akX7SfHXgYuYcjy+FYTNlLyV5HWhFTyIYpVUu/RxBHepAiG5x+/9gQeDLNbfsqAemysP72dWTY2hNb17WeAqzmrkMxVnYVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yODUiJDIKb6/jql6waR/GbEtnG0ap615UUoEgXcJUQU=;
 b=FwcNa90x6rDRa+GWPXNAyBMGnKL4xropIt7DMueEf6xaVJC2D7mPIWeTJgUMu5EBV2rVVwhnm204rA445Rkvp09s7ZOT5ex24oW5Kq5bKXeV7wxcGYtLLyKDrkS6RnxjgwVtxjNrRTphDbuX19tm67rISjGxU1h2RUlRhtQQqDk=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by BN7PPFFF39339DD.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6eb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:01:11 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 20:01:11 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 8/9] drm/amdgpu: add NVE queue types and context support
Thread-Topic: [PATCH v4 8/9] drm/amdgpu: add NVE queue types and context
 support
Thread-Index: AQHdiZ31EBIGOLLw006ztIIhoidfn7da+L0AgABgNGA=
Date: Sun, 13 Dec 2026 20:01:11 +0000
Message-ID: <MN0PR12MB59784C00D0F950DB38097D0195512@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-9-ruijing.dong@amd.com>
 <sashiko-outbox-266817@kernel.org>
In-Reply-To: <sashiko-outbox-266817@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-13T19:13:52.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|BN7PPFFF39339DD:EE_
x-ms-office365-filtering-correlation-id: 77db4dc3-130c-4a62-0f02-08df5953d5c5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|261009223027099003|6133799003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: ZPAPmG7bVAIc1/7gvg+unumKDx4QFlPoQaBUoSelA9cArUrd9p5Uv66YZ44kScVIf8aYz4EkRbUUFtihydGTLz2rKmObWX47zuBNVPEjv4Y5gI3hHLSqvJPGkY+JQqjgPMKUQos8mH4ewVD/f4+YCndMQ1Y7zLAkWpvSEivhR0rUvPgaEuUTrma/3puuf1FdRXK8IWZVaQUSvtxIEBtoQMA/hF+a+wvRUJSN3a/tKmwg7G9UIhRTPQVzAs5U9lhN2j5zQjqghPUq8tDCHUp6EnEuMNmv3FX6yf14m64rjxaZJ0qWAJAfFvmYIEwqhQ9/lyYH8TvOmR0SPp05wxI8kh4SuzqJKmM3G8aUoBop1AmjcAC2Z5NB0ueyayuiKxYSpfe+snFIS2CXp7RcHVyS1iK4XA28hTGkgLSkFIcOxX50aBPG6fWjFOGD+3KOCjAnvW7PDO0+DYnT1GhCZpGQoJR3krlZNr4owOWPQ7S97jXzuBZ8o5sVbOJqWOH6vlj4UHrbU+SNZbCZavLvufoVx3CB+vMT+TLJ1kdjchX6akIwHWNNfulFd+F6XXz6z9xABh8rG7zVm1w4FwqnFRSabKsUIOBerKELLEM/UPCWzTbfSO3xPK+XDOBNFFwnYnx0pZzhzzCrtamQfN0Hq/KyqFgUyrkc9B0gdNeJ+73k3rY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?I3zRDCG0JZGtTCQvPiZgFPBXMZAbO/7kH0pbIrbxr2OZK68ZclBHygEkb1GY?=
 =?us-ascii?Q?wlD0npuUSrWru26okQ8IusKIzFhicEqVjGOqrnnAlH/qURcczbKJ4UdcsBdH?=
 =?us-ascii?Q?7/j4OgpcNE1ksl7qxu1Stkb8HMbQyg4clNxtzFoUoSLUXzeUo4VdmrEfRsOi?=
 =?us-ascii?Q?hPMFudOSIbeNM/OijT4OicfDpe7T1mnDJ28XULnrQb/j82mYdHa0HFbEQziE?=
 =?us-ascii?Q?KI9PRKUa2HgYPaIz2Tb6A35oj4RMh3fC4LJsStlaixtA1imsqMAj65cKDZfi?=
 =?us-ascii?Q?J2dpX3amfnLhgDibherUv7LC8SJ+yQc8yh87zIotWr7rNSohrERwGRBCtorq?=
 =?us-ascii?Q?k30EtuWRnPxggQ3o2QVphhdLLhKNFxdA9Y8gPHENUd6EzJOf/Wt3nKsGq+am?=
 =?us-ascii?Q?UUEMG4nBNAYJ4q1uMNtLo7wlslyWOcChO38GEf2FQ1CgFTM07eaRLNNgyVEK?=
 =?us-ascii?Q?+d6itwenWAm0JNEAmtGAGY0bvEnqTwajnETtvN8ameMY2cmldd0b9ldqRYMP?=
 =?us-ascii?Q?sKphPslGzmwYpeb/0EX7W9LXren8wkx/VeBmIFZDB0WYUF5BMwm7MCNSIuup?=
 =?us-ascii?Q?IRVNoQQNHV3emoyx+ItRpgz8zwxUjpoOgWEZtLW5seiyYjVz1ko6Vqxt8mYw?=
 =?us-ascii?Q?+US6FKkKu6WgnkVYUG0ADdFsYvUH1b3Zp+yGdu3EivebJTdB195DLB4MHTWF?=
 =?us-ascii?Q?FTHOgNTUY7CsKEIaDBFKig0MiM377jlsPf59hVYyoht7qPfZLvbyrlIz1sGX?=
 =?us-ascii?Q?fvuzNN8PESFdLSuLSrXCEtC7ULZhZDc+0leV+fQyyby2hsszmXCNOrGGyHi5?=
 =?us-ascii?Q?EJKW5wCEVG3PqD1VMwcbhE/cXEPz/CyEEDgafpkgzZn6JMVTTyHPbgA3pYMP?=
 =?us-ascii?Q?Rm3G8AemAEJxy4s2lLSAQxWL1zJsUUp5Vvvd++4tAriX1KCpKGje5eo0YLeD?=
 =?us-ascii?Q?kIisr6krK1Fux3s5jBIDMkZbDfQzrQ4RkKYkY8ybU11ayhLbMFLgCVDZVu2X?=
 =?us-ascii?Q?t84A0f4sHRxVwGsXfI7XQFkAVBuCrYKu89/8p0KkIR2st9/ooYykGqoFD8kc?=
 =?us-ascii?Q?8ttYMn9FFlTfQGGmyI8ixD116slcTqKW76KXSdqG+cnxJbXMQsuv5kMAPrFR?=
 =?us-ascii?Q?uUXuz2GJdQU2ALUBRKXRoElCH9/ME0jfhxDiivhMHu7nDflFUhzoNj9KXC9s?=
 =?us-ascii?Q?NPDS4e7lsbGASq+A42VqmFQCFb9qOA/xalcMUoM6t3NoWK1KjXkp4dBK7D6M?=
 =?us-ascii?Q?VhGF/YlNZ5Bu7qiKe8epzmg/24q9Akzu3AFAOtJTWA4N79zYlLJmmGp6Qh86?=
 =?us-ascii?Q?zfg3N6eOIEXU4+VO+y1VTKKTJOQ6W8xRicIUvRUwZBLupqrf/mi9zupHReT9?=
 =?us-ascii?Q?835q0kL0KkAMrbbAC7VHVnpXOzmcZRxhCD172SQ2goF0J/l9gApOrTLU20IF?=
 =?us-ascii?Q?lswdr8p8Y2c41IhwKfrngfMvb+OJmacj/S3KYD3C4be2aoJzZBKQzwtRsaDA?=
 =?us-ascii?Q?Nb0x2Tl2j6JOT5W8DCeRv8MSLL6NZNoMJ50Idv2XgycL85fb7p2Ygt/r6T0Q?=
 =?us-ascii?Q?wIZ3fje3jq8i5pvO7peWeFcfSMldFMqrfbeHticZdJ1uFq/sJSf0dNHA5ro9?=
 =?us-ascii?Q?aJkXdkva5KfO9o7Nu2YXL+alBHTAY9OhX7ES6AbV2IUheZ3OxLd/BZKz3wWu?=
 =?us-ascii?Q?Ye/KBFmDUJChTIxQmECSutbNnBlmFTYQo2S2EMGJrV4i66JU?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77db4dc3-130c-4a62-0f02-08df5953d5c5
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 20:01:11.2975 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 09xItoDShVQDClBBy/fdaWPjB5YfH942dMFGaYmYXxH9yMi7VzcOO9Y0RFr9QxU7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFFF39339DD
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

On Sun, 13 Dec 2026 13:29:32 +0000, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
>   ring submission

Same two cases as on patch 6. On the normal path only ring->wptr_old can
go stale, and no NVE path reads it. The other case needs a failed
power-on first; that queue's job then times out, and the reset
re-initializes the queue's ring context before it adds the queue again.

> --
>
> commit 46a27915518833649d86eb38d951e0b74b4213d5
> Author: Ruijing Dong <ruijing.dong@amd.com>
>
> drm/amdgpu: add NVE queue types and context support
>
> This commit registers context entities, fdinfo engine names, IB limits,
> scheduler submission depth, and reset-type checks for the NVE queue types=
.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_ctx.c
> > index 415f23aa08a0c..c55f0a98624eb 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> > @@ -44,6 +44,13 @@ const unsigned int amdgpu_ctx_num_entities[AMDGPU_HW=
_IP_NUM] =3D {
> >     [AMDGPU_HW_IP_VCN_ENC]  =3D       1,
> >     [AMDGPU_HW_IP_VCN_JPEG] =3D       1,
> >     [AMDGPU_HW_IP_VPE]      =3D       1,
> > +   [AMDGPU_HW_IP_NVE_DEC]  =3D       1,
> > +   [AMDGPU_HW_IP_NVE_JPEG] =3D       1,
> > +   [AMDGPU_HW_IP_NVE_ENC]  =3D       1,
> > +   [AMDGPU_HW_IP_NVE_VPP]  =3D       1,
> > +   [AMDGPU_HW_IP_NVE_AES_0]        =3D       1,
> > +   [AMDGPU_HW_IP_NVE_AES_1]        =3D       1,
> > +   [AMDGPU_HW_IP_NVE_VPP_ML]       =3D       1,
> >  };
> >
> >  bool amdgpu_ctx_priority_is_valid(int32_t ctx_prio)
>
> [Severity: Medium]
> Can exposing all NVE queue types to concurrent user-mode submission allow
> nve_v0_5_cold_init() on one queue to wipe a peer queue's ring state
> mid-submission?
>
> Each NVE ring has its own drm_gpu_scheduler worker with no cross-ring
> serialization.  When NVE is gated and set_pg_state() fails for queue A in
> amdgpu_nve_ring_begin_use(), vinst->reset_mutex is dropped with cur_state
> still AMD_PG_STATE_GATE and amdgpu_ring_alloc() still returns 0.
>
> Queue A then emits into its ring while a peer queue B can run
> nve_v0_5_cold_init() and reset every active queue's ring context and
> buffer:
>
> CPU0 (queue A)                     CPU1 (queue B)
> amdgpu_ring_alloc()
>   amdgpu_nve_ring_begin_use()
>     lock(reset_mutex)
>     set_pg_state() fails
>     unlock(reset_mutex)
>   returns 0
> amdgpu_ib_schedule()
>   writes ring buffer / wptr
>                                    amdgpu_nve_ring_begin_use()
>                                      lock(reset_mutex)
>                                      nve_v0_5_cold_init()
>                                        nve_v0_5_init_ring_ctx(qA)
>                                          zeros ring_ctx, wptr, ring
>   nve_v0_5_close_frame()  <-- bogus frame length
>   nve_v0_5_ring_set_wptr()  <-- writes non-zero ring_ctx->wptr
>                                      cur_state =3D AMD_PG_STATE_UNGATE
>                                      unlock(reset_mutex)
> next job on queue A:
>   nve_v0_5_set_pg_state_full()
>     nve_add_queue()  <-- hands corrupted ring_ctx to firmware
>
> Zeroing ring->wptr or rb_frame_start_wptr mid-frame can trigger
> WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) in nve_v0_5_close_frame() and
> leave a corrupted non-zero ring_ctx->wptr, which nve_v0_5_ring_set_wptr()
> writes before checking cur_state.
>
> Once queue B sets cur_state to AMD_PG_STATE_UNGATE, a second job on
> queue A (allowed by sched_hw_submission =3D 4) skips nve_v0_5_cold_init()
> and passes that corrupted ring_ctx to firmware via nve_add_queue(),
> wedging NVE.
>
> Even on the normal cold-wake path, amdgpu_ring_alloc() reads ring->wptr
> and writes ring->wptr_old before begin_use() acquires vinst->reset_mutex,
> creating a data race with nve_v0_5_init_ring_ctx() zeroing those fields.
>
> Reinitializing a queue's ring context before nve_add_queue() (or failing
> ring submission when begin_use() cannot power on NVE) would avoid handing
> a corrupted ring to firmware.
>
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261211183129.3936196=
-1-ruijing.dong@amd.com?part=3D8

Thanks,
Ruijing
