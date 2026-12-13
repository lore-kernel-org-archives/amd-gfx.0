Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AD9606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z2/3vHwc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B596010E80C;
	Sun, 13 Dec 2026 20:01:19 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010059.outbound.protection.outlook.com [52.101.201.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F00C110E80C
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:01:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pAV6Hf6DZ0iWZWR0d0+MNF2ygoMNGFXlF4GY6KbZZWCJ9jhdEpBMEkhWnqJT0Iio9tvBDvVGQxwbxlTePQzRkRAgcP2aWe2yocbP62eQosTfuzV4NykrPQ5F1VeW/0RC7oRim2b33zEF8jonnAAjZdbMUnQAFwAozEC7/81mFOFYWr7QBks+B/OpBVOEutTsQBQG4QxMSjcq0xXML33eRhLzQURxxaa0xIl5WGGVnPVdCL/Iv7mMm8nQZ62xOnM5M0aXZNayt+2hmJ3w1PwvolKml4yuuaCYRrsop6Af973RGTZiI4AVgN2zSEkZIpi/2Bm1k8zmtmGon8yam8FXsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9dgPKFvXLjLC2KYFy9E7ytkO72jn769TXLOjyEGxwEQ=;
 b=Md/kot8QF0U4eJAQ80Gb0UurdkaS5fX68b5WYtf8rlmw3cRh+d9J1EEKYy9kuwsWfMAAUpGuJ+4uWHE1CJ7krjmabUOg/KmOJZAvCG06yGad41D4YLoLo9OP3O9GMTwzQJLjeAIonbiez+ks7ivg9CjDZM+HZ4LUYp6TYP1+o3iETHwGaHmUvolFiED7atX9/1J7xR+C3ueaJP7Lt2y8taY1eIQ1358N67zdKJFVQjIAKL+WqHkc2Dfdi/oQh+z1hC+XnqJ4fAuJC5tQkMLj2TrxiV/J5ykLSbD2JfPlQQjH9CKvbSg2B+f1WqtchYF+XOPhlPfSQGXzIA+9TyQo9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9dgPKFvXLjLC2KYFy9E7ytkO72jn769TXLOjyEGxwEQ=;
 b=z2/3vHwcOIYdkWBC+O/IstIMSj5I+RSwH6YKju75xveDi/geJWNmF0FQYTLzXnsqQT18ko0XcL15hDlFOyC7dwJ4BZXm8AGkvJfc2iZtcSWEtMrMDn8vT7IOVfIV86uGkENB/Ek0USVUDI/+GvEO+y/MxuJRjAC9j9p6v0fpxtQ=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by BN7PPFFF39339DD.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6eb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:01:06 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 20:01:06 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 6/9] drm/amdgpu: add NVE v0.5 IP block
Thread-Topic: [PATCH v4 6/9] drm/amdgpu: add NVE v0.5 IP block
Thread-Index: AQHdiZ31XkCZKtNL806UmY0YRt+vTrda+n8AgABecmA=
Date: Sun, 13 Dec 2026 20:01:06 +0000
Message-ID: <MN0PR12MB5978F32CBEF083B7A847E47895512@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-7-ruijing.dong@amd.com>
 <sashiko-outbox-266823@kernel.org>
In-Reply-To: <sashiko-outbox-266823@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-13T19:13:51.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|BN7PPFFF39339DD:EE_
x-ms-office365-filtering-correlation-id: 71843d6b-c6fb-490e-8597-08df5953d2d3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|56012099006|11063799006|4143699003|261009223327099003|261009221227099003|261009220027099003|261009221727099003|261009223027099003|6133799003|3023799007|38070700021|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: x+tcNLIADi2wP1QxiqgLli4QGaIm9SrR8o6tDY3A1wqiJyjt43xkvnrPpBLp5dfH+GG7WkTfQzgkKKxfIlQMFGxmdqxfkkILjriHI5Q1kx8/OBrzGRJkKZL4D2xIJX9Rs2QKiXogs8h+Eq3+G7wWYGn7rxCrlW0ilaBKk1exbURypo5g7SZzydGna7Ngichk76ZZQFuo8DLpcY1/xbJNIQ47Qdc9UXGL8YhoamT4BIaLITga6dKtv7FUpp6N/MOd5r/EzDzCfVjHttXrDFnYOI5nENnk3VItgOkkxpwT1yvNVyzn7MUHaHjidwAX3kbxnssjuuM9BUn9PgRej+9rlOuw1WQBLrqSMKTCOxpYOhD3PUoMC3WnAo59+mjCRpHjPJrXCpjuvNFb4vTxLMhO1+W8TbzoLD8ccPmKRVQghBYnqkzsdQ5PK2iF8ADXue7Uly/Thw+oGJ+2h1MamJfEBtvnrqqEOc9EyXkGmfVdVFAyXGEP/X1heFgKmRO3K5k3MUnOF8VC/K0DdAJjI7JnUC3jC4Z1Pihl6bFtm8rVww5WDiKU/mK9JSZOP+j4Qr3XK2nFQ9EpyXBw3OUDFfRg/9vRHFaFUrx2f/R4OiT34uA+I8b6m/uWJKAHz1GNQ0pB4U9VeGWsn0jZwrJFOBtvVstl7OxJLAzzYwWwo51wHOA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(4143699003)(261009223327099003)(261009221227099003)(261009220027099003)(261009221727099003)(261009223027099003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?CXt4foVGV4qsRsrqbWuremtxsotqPGZZC6ve4w/6htfeVIMCskCPIlwYDDoo?=
 =?us-ascii?Q?MRKuZt9Utw00FklLga42o0C+6QatEa1hWl15PS0Id+Vtn+qVe0J3RcsKgCDm?=
 =?us-ascii?Q?PrqISx7K0pTSShWnrUWPLMBc/wjNbBjyEwL3Cie+sPIrrJf0Chd/gHpKAvr8?=
 =?us-ascii?Q?udpOcX4TGldo0Td1yL5OuVTILXcI68Bu6Wv9KqDhoOrMdAd8L/eFH5gO2p0d?=
 =?us-ascii?Q?+lDXSJj4aVN48Rsleunf8LlHfVuCAddaVJqppTCdBoaQvMQVSPVoEXOQd0jZ?=
 =?us-ascii?Q?xcTtzZmY4+LXcgFmujIHFRDhKZksekyPP466hUmFf7eCU21p5Fg8Fd7+mi3+?=
 =?us-ascii?Q?Pdo/kkH78d5w/p17AOokngDtOQv+ljVugXcUxBoV8Ncqg+SmyCuNqPvv1deH?=
 =?us-ascii?Q?BApbIiK2up/NKJ/ubQUBKiR5ljr0gBIBExvtNC/ECYtABVCL7gvG95POf6q5?=
 =?us-ascii?Q?AKuzGmz/rFo6KB5U8HatnWxW9A6DT+nT0g8EAF5aVNsATchu3hHuT6YeByjv?=
 =?us-ascii?Q?v/L2MJmhZz3/kHP76Qka0m5972uyEo6Yp1zfsyumaX5jS0V0LEv0UD6zhMzX?=
 =?us-ascii?Q?/xBlFf8QPwvXjbmiGc2ZBvD4Pv3/RhaLoBd/3a9bg+uY1KS6ngNDgjfYgutE?=
 =?us-ascii?Q?rHZh0SnINXcBhd0v3HQ4wDkdQtIxtt6GuawfPcOg+R0SE36VGCX1nAyXcpTW?=
 =?us-ascii?Q?Q2ou5zV5vmM3ZfkJR+hIl0RRGEVqD73olwWQtp59h02KySVIf9pN37pta5/m?=
 =?us-ascii?Q?7f+tVF7bYcG4NS0aWduzFXRnLIdYt+ExxbNF0EWZ2eisv9tI2MQCFiFBovfQ?=
 =?us-ascii?Q?YSJUBB6ZWBKUGBE5Ry+7NdOmMXFSd7KiknACeFLtOW98W9OCnAXuMLV0afS6?=
 =?us-ascii?Q?jHG0t0XLOLwCMIp7cpEFD2kgpj0LggWrjpXAudAXp2cWj1QyfwyZh+WZyx6t?=
 =?us-ascii?Q?AlBUD0yTSqpJEbvBgwYuJfwxENQItvgvFIwKjYOBbmTdjLLF2NcE4K2nP4Ev?=
 =?us-ascii?Q?uVeVyYfefNi63tLCVg50Ksr6JzDX9l4bpZog1rDJfz6WrEKhoNA/+hS1kIaS?=
 =?us-ascii?Q?blDKSjjna4Kr0NEYv+6xRlAazASG4QjxYSQtZzCTXe88wNkgwU/KrnkNdQhZ?=
 =?us-ascii?Q?Lw3/kaXj1j+1R5vYpCFBUyNSpnfse6OVqwn1b2cCZfowY/ucyB0MX5dx40C8?=
 =?us-ascii?Q?RSAHbWdJkuVjHMAAuVwa6Ad7K9blTVi2KQClYPJKlPjMl1PIgF+y5c/INkjr?=
 =?us-ascii?Q?DQf/seNEQg3HoOC26+lkmabaGp4M5zKfTrGWQkFnlI2ry541yXmwSb3PkPug?=
 =?us-ascii?Q?qKdS5TGYbCI1lVFuOddyiXy/6OzDNPpF6FmKlJG8KQ+TTncBq0gQmOVj1Zv+?=
 =?us-ascii?Q?2GJmc1bzBhOPQai6ri8kFRQc1Oe8bMB5A3r/WdQfNYWXpWjfy8gKkjzKHqaf?=
 =?us-ascii?Q?FOuX4sjlnxqdxe8vdFVsDK7bKJ9Cmjk9ja8w7h/Ch6l67l1FcPHzP0xOy3+8?=
 =?us-ascii?Q?rYZQ9IWtx3G3Okiv6YeL8e+TpXQmFlso7CQViwl1oG39l0YtqniNtmkSzC5P?=
 =?us-ascii?Q?6UZ6vdfWgpgXuiG4U6AmJG7Jc+/9Vu3pzytszeS41WhoKMitgySStEyZWLqS?=
 =?us-ascii?Q?TpZxSyz41Whl1Pl4MUzTkBAsJC4dC+lyRZOFpYwthdZEUk59VRoWz9mUnuuj?=
 =?us-ascii?Q?xhd+aPLEzPhqtZ67/RD01fd61zvlvowtF8zPC8KPi5l5p72d?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71843d6b-c6fb-490e-8597-08df5953d2d3
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 20:01:06.3922 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QHqD6V/7HayZcleWWj4w+Rq+vIo6LRj4B/XQ7439bTMjfThHul2a5MTyczy2pnsd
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

On Sun, 13 Dec 2026 13:35:50 +0000, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 11 potential
> issues to consider:
> - [High] drm/amdgpu: sleep in atomic context in nve_v0_5_ring_doorbell()

SR-IOV VF is not part of this series.

> - [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released
>   slices off

Queue removal only updates the scheduler's own state, so it does not need
the released slice. Only the log disable does, and nve_disable_logging()
sends it only when the nvefw_log debug parameter is set; its wait is
bounded by a timeout.

> - [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failure
>   before stop

On NVE 0.5.0 this cannot fail in this series: its slice control is not
part of it. On NVE 0.5.1 the base slice is on whenever subsys_up is set,
so a failure only leaves a released DEC/ENC slice off, the full_gate case
above.

> - [Medium] drm/amdgpu: double-free and WB slot 0 corruption on ring init
>   fail in nve_v0_5_sw_init()

The double free is in amdgpu_ring_init(): its ring BO error path frees
ring_backup without clearing the pointer, so any later amdgpu_ring_fini()
of that ring frees it again. A separate fix for amdgpu_ring_init() is
coming. The WB case needs amdgpu_wb_get() to fail at probe, and
amdgpu_ring_fini() frees the offsets the same way for any ring. The ucode
entry is not used after a failed sw_init(); amdgpu_vcn_sw_fini() leaves
its entry the same way.

> - [Medium] drm/amdgpu: NVE reset races with direct IB tests and PCI
>   error recovery

Not NVE specific: amdgpu_job_timedout() runs every per-queue reset without
reset_domain->sem, so any queue reset can overlap the debugfs IB test or
PCI error recovery; amdgpu_vcn_ring_reset() stops, tests and restarts the
rings of a VCN instance the same way. Restarting a ring that failed its
boot IB test only restores its boot state: sched.ready stays false, so
amdgpu_ib_schedule() rejects its jobs.

> - [Medium] drm/amdgpu: nve_v0_5_cold_init() races with peer ring emit
>   after ungate failure

Valid, but only after a failed power-on, which is already an error path;
on the normal path no ring is written while nve_v0_5_cold_init() runs. The
damage stays in that queue's ring, and the timeout reset rebuilds it. VCN
has the same window: amdgpu_vcn_ring_begin_use() ignores a failed
power-up, and a peer ring's vcn_v3_0_start() then re-programs every ring
of the instance.

> - [Low] drm/amdgpu: missing cpu_to_le32() in NVE encode and VPP IB tests

Will be fixed in v5: the encode and VPP tests will use cpu_to_le32() too,
and the IB pointers of all three tests become __le32 *.

> - [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
>   vinst->queues_up

Valid but narrow: it needs NVE 0.5.0 (its SMU and PSP support follows this
series), an IB test from debugfs, and a queue reset that has just failed.
At worst that test IB times out; the instance reset then adds all queues.

> - [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after
>   -ETIMEDOUT

Valid, fault path only: it needs a hung scheduler at boot, resume or
reset. Each further sub-system then adds one more command timeout before
the same abort.

> - [Low] drm/amdgpu: unaligned context buffers over-allocated in NVE v0.5
>   IB tests

Will be fixed in v5: 256-byte alignment is enough for these buffers, so
the extra page goes.

> - [Low] drm/amdgpu: data race on ring wptr/wptr_old in
>   nve_v0_5_init_ring_ctx()

Only ring->wptr_old is written before begin_use(), and no NVE path reads
it. Every other ring access starts after begin_use() returns.

> --
>
> commit e2a11651468978ef83650e977b0110676ea0d7e1
> Author: Ruijing Dong <ruijing.dong@amd.com>
>
> drm/amdgpu: add NVE v0.5 IP block
>
> This commit adds the NVE v0.5 IP block implementation, including power
> gating, reset handling, ring buffer and firmware queue helpers, and the
> per-engine IB tests.  It also registers the NVE IP block type and IH
> client ID.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/am=
d/amdgpu/nve_v0_5.c
> > new file mode 100644
> > index 0000000000000..fd843f1ca532a
> > --- /dev/null
> > +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
> > @@ -0,0 +1,2088 @@
>
> [ ... ]
>
> > +   ring->wptr =3D 0;
> > +   ring->wptr_old =3D 0;
> > +   if (ring->wptr_cpu_addr)
> > +           *ring->wptr_cpu_addr =3D 0;
> > +   amdgpu_ring_clear_ring(ring);
> > +}
> > +
> > +static void nve_v0_5_init_inst_ctx(struct amdgpu_device *adev, int ins=
tance)
> > +{
> > +   struct amdgpu_nve_inst *nve =3D adev->nve.inst + instance;
> > +
> > +   for (int i =3D 0; i < NVE_QUEUE_TYPE__MAX; ++i) {
> > +           nve->rb_frame_start_wptr[i] =3D 0;
> > +
> > +           if (nve_v0_5_queue_active(i))
> > +                   nve_v0_5_init_ring_ctx(nve, i);
> > +   }
>
> [Severity: Low]
> Can nve_v0_5_init_ring_ctx() race with amdgpu_ring_alloc() on a peer queu=
e
> during wake-up from idle power-gating?
>
> On NVE 0.5.1, each active queue has its own scheduler workqueue.  When on=
e
> queue wakes a gated instance via nve_v0_5_cold_init(),
> nve_v0_5_init_inst_ctx() zeroes ring->wptr and ring->wptr_old for every
> active queue while a peer queue can enter amdgpu_ring_alloc() before
> begin_use() acquires vinst->reset_mutex:
>
> CPU0 (queue q1)                   CPU1 (queue q2)
> amdgpu_ib_schedule()
>   amdgpu_nve_ring_begin_use()
>     mutex_lock(&vinst->reset_mutex)
>     nve_v0_5_cold_init()
>       nve_v0_5_init_inst_ctx()
>         nve_v0_5_init_ring_ctx(q2)
>                                   amdgpu_ib_schedule()
>                                     amdgpu_ring_alloc()
>           ring->wptr =3D 0;             ring->wptr_old =3D ring->wptr; <-=
- race
>           ring->wptr_old =3D 0;
>                                       ring->funcs->begin_use()
>
> This causes a data race on ring->wptr and ring->wptr_old under KCSAN,
> though wptr_old is not read on NVE rings.  Initializing each queue's ring
> context lazily when that queue is added would avoid touching peer rings.
>
> [ ... ]
>
> > +                   r =3D amdgpu_ring_init(adev, ring, 512, &adev->nve.=
irq, i,
> > +                                        AMDGPU_RING_PRIO_DEFAULT,
> > +                                        &adev->nve.inst[i].sched_score=
);
> > +                   if (r) {
> > +                           amdgpu_nve_sw_fini(adev, i);
> > +                           goto err_fini;
> > +                   }
>
> [Severity: Medium]
> Can calling amdgpu_nve_sw_fini(adev, i) on an amdgpu_ring_init() failure
> double free ring->ring_backup and corrupt writeback slot 0?
>
> amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] before
> allocating writeback slots, ring->ring_backup, and the ring BO.  Because
> amdgpu_nve_sw_fini() runs amdgpu_ring_fini() on every ring slot in the
> instance, the partially initialized failed ring passes the guard in
> amdgpu_ring_fini().
>
> If amdgpu_bo_create_kernel() fails, amdgpu_ring_init() frees
> ring->ring_backup without clearing it to NULL, so amdgpu_ring_fini() free=
s
> it a second time.  If an earlier step in amdgpu_ring_init() fails, zeroed
> *_offs fields cause amdgpu_ring_fini() to clear bit 0 in adev->wb.used.
> In addition, amdgpu_nve_sw_fini() releases adev->nve.fw after
> amdgpu_nve_setup_ucode() already stored it in
> adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw, leaving a dangling pointer.
>
> [ ... ]
>
> > +   if (!(vinst->subsys_up & BIT(type))) {
> > +           r =3D nve_enable_logging(vinst, type);
> > +           if (r)
> > +                   dev_err(adev->dev, "Failed to enable logging for su=
bsystem[%d]!\n",
> > +                           type);
> > +
> > +           r =3D nve_boot_subsystem(vinst, type);
> > +           if (r) {
> > +                   *failure =3D "boot";
> > +                   return r;
> > +           }
>
> [ ... ]
>
> > +   for (int i =3D 0; i < NVE_SUB_SYSTEM__MAX; i++) {
> > +           enum nve_subsystem_type type =3D i;
> > +           const char *subsystem_name;
> > +           const char *failure;
> > +           uint32_t to_add =3D nve_subsys_queues(type, queues) & ~vins=
t->queues_up;
> > +
> > +           if (!to_add)
> > +                   continue;
> > +
> > +           r =3D nve_v0_5_start_subsystem(vinst, type, to_add, &failur=
e);
> > +           if (!r)
> > +                   continue;
> > +
> > +           subsystem_name =3D amdgpu_nve_get_subsys_name(type);
> > +           dev_err(adev->dev,
> > +                   "%s subsystem failed to %s (%d); stopping rings for=
 upper-layer escalation\n",
> > +                   subsystem_name, failure, r);
> > +           if (stop_rings)
> > +                   nve_v0_5_stop_rings_for_subsystem(vinst, type);
> > +           ret =3D r;
> > +   }
>
> [Severity: Low]
> Should nve_v0_5_start_subsystem() and nve_v0_5_start_boot_sequence() bail
> out once the scheduler command queue returns -ETIMEDOUT?
>
> Unlike nve_v0_5_stop(), which stops issuing commands after a timeout, bot=
h
> functions keep polling the hung command queue across the remaining
> subsystems.  Because multi-subsystem callers like nve_v0_5_reset_instance=
()
> immediately abort and power off the instance on any error, this stacks 3 =
to
> 6 seconds of synchronous timeouts while holding vinst->reset_mutex.
>
> [ ... ]
>
> > +   /* A clock-only gate keeps the queues: skip only when nothing is bo=
oted. */
> > +   if (vinst->cur_state =3D=3D AMD_PG_STATE_GATE && !vinst->subsys_up)
> > +           return 0;
> > +
> > +   ret =3D nve_v0_5_stop(vinst);
> > +   r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
>
> [Severity: Medium]
> Can nve_v0_5_full_gate() call nve_v0_5_stop() while ENC or DEC slices are
> already powered off?
>
> On NVE 0.5.1, when one slice idles past AMDGPU_NVE_GATE_DELAY before the
> other, amdgpu_nve_idle_release() powers off the idle slice via
> amdgpu_nve_pg_release() while leaving its bits set in vinst->subsys_up an=
d
> vinst->queues_up.  When the remaining slice later idles,
> nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly without
> powering the released slice back on, unlike nve_v0_5_hw_fini().
>
> Running NVE_SCHED_CMD__DISABLE_LOG or NVE_SCHED_CMD__REMOVE_QUEUE with a
> slice unclocked can stall nve_v0_5_stop() for NVE_WAIT_COMPLETION while
> holding vinst->reset_mutex and adev->reset_domain->sem, blocking NVE
> submissions and GPU reset.  Powering on AMD_NVE_SLICE_ALL before calling
> nve_v0_5_stop() when vinst->subsys_up is non-zero would keep the idle pat=
h
> consistent with nve_v0_5_hw_fini().
>
> [ ... ]
>
> > +   ret =3D nve_v0_5_cold_init(vinst);
> > +   if (ret)
> > +           return ret;
> > +
> > +   ret =3D nve_v0_5_start(vinst, false, queues);
> > +   if (ret) {
> > +           nve_v0_5_abort_start(vinst);
> > +           return ret;
> > +   }
>
> [Severity: Medium]
> Can nve_v0_5_cold_init() wipe a peer ring that is still emitting a job
> after an ungate failure?
>
> Because amdgpu_nve_ring_begin_use() returns void, if
> set_pg_state(AMD_PG_STATE_UNGATE) fails on queue q1, begin_use() releases
> vinst->reset_mutex with vinst->gated still true and amdgpu_ib_schedule()
> continues writing packets to ring[q1].  A concurrent submission on peer
> queue q2 then enters nve_v0_5_cold_init() without checking peer
> submit_cnt[], zeroing context.cpu_addr and resetting ring[q1]:
>
> CPU0 (queue q1)                   CPU1 (queue q2)
> amdgpu_nve_ring_begin_use()
>   set_pg_state(UNGATE) -> err
>   mutex_unlock(&vinst->reset_mutex)
> amdgpu_ib_schedule()
>   writes packets to ring[q1]
>                                   amdgpu_nve_ring_begin_use()
>                                     mutex_lock(&vinst->reset_mutex)
>                                     nve_v0_5_cold_init()
>                                       zeroes ring[q1] & ring_ctx[q1]
>                                       <-- corrupts in-flight frame
>   nve_v0_5_close_frame()
>   nve_v0_5_ring_set_wptr()
>
> Zeroing ring[q1].wptr mid-frame trips WARN_ON_ONCE(total_dw >
> NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and if CPU1 finishes ungating
> before CPU0 reaches nve_v0_5_ring_set_wptr(), CPU0 rings the doorbell on =
a
> torn frame.
>
> [ ... ]
>
> > +   if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> > +           return 0;
>
> [Severity: Low]
> Should nve_v0_5_set_pg_state_clk_only() check (queues & ~vinst->queues_up=
)
> when cur_state is AMD_PG_STATE_UNGATE, as nve_v0_5_set_pg_state_full()
> does?
>
> If nve_v0_5_reset_queue() fails after clearing BIT(q) from
> vinst->queues_up, it releases vinst->reset_mutex while cur_state stays
> AMD_PG_STATE_UNGATE.  Before the fallback nve_v0_5_reset_instance() runs,
> a concurrent direct IB test entering amdgpu_nve_ring_begin_use() gets 0
> here and submits to a queue that is not registered with firmware, causing
> that IB to time out.
>
> [ ... ]
>
> > +   spin_lock_irqsave(&vinst->doorbell_lock, flags);
> > +   val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, of=
f);
> > +   WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> > +                       val | mask);
> > +   spin_unlock_irqrestore(&vinst->doorbell_lock, flags);
>
> [Severity: High]
> Can these register accesses sleep while holding vinst->doorbell_lock with
> interrupts disabled under SR-IOV runtime?
>
> RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET() do not pass
> AMDGPU_REGS_NO_KIQ, so when amdgpu_sriov_runtime(adev) is true the call
> chain goes through amdgpu_device_rreg() -> amdgpu_kiq_rreg(), which eithe=
r
> calls amdgpu_mes_rreg() (acquiring mes->mutex_hidden) or invokes
> might_sleep() and msleep() in process context.  vinst->doorbell_lock is
> never acquired in interrupt context, so either using
> RREG32_NO_KIQ()/WREG32_NO_KIQ() or converting doorbell_lock to a mutex
> would avoid sleeping in atomic context.
>
> [ ... ]
>
> > +   /* Jobs that bypass the schedulers wait on reset_mutex until the qu=
eues are back. */
> > +   WRITE_ONCE(vinst->gated, true);
> > +
> > +   r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
>
> [ ... ]
>
> > +   /* The queue tests below go through begin_use: take its fast path. =
*/
> > +   WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
> > +   /* Pairs with smp_load_acquire() of ->gated. */
> > +   smp_store_release(&vinst->gated, false);
> > +
> > +   /* Queues are wiped: fail stale fences before validation IBs signal=
 them. */
> > +   for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> > +           if (nve_v0_5_queue_active(j))
> > +                   amdgpu_fence_driver_force_completion(&vinst->ring[j=
], guilty);
> > +   }
> > +
> > +   for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> > +           /* Skip rings that failed their boot IB test. */
> > +           if (!nve_v0_5_queue_active(j) || !vinst->ring[j].sched.read=
y)
> > +                   continue;
> > +           r =3D nve_v0_5_validate_queue(&vinst->ring[j]);
>
> [ ... ]
>
> > +unlock:
> > +   if (!r) {
> > +           for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> > +                   if (nve_v0_5_queue_active(j))
> > +                           drm_sched_wqueue_start(&vinst->ring[j].sche=
d);
> > +           }
> > +   } else {
>
> [ ... ]
>
> > +   r =3D nve_reset_engine(vinst, amdgpu_nve_queue_info[q].reset_target=
);
> > +   if (r)
> > +           return r;
> > +
> > +   WRITE_ONCE(vinst->queues_up, vinst->queues_up & ~BIT(q));
> > +   r =3D nve_v0_5_remove_queue(vinst, q);
> > +   if (r)
> > +           return r;
> > +
> > +   nve_v0_5_init_ring_ctx(vinst, q);
> > +   r =3D nve_add_queue(vinst, q, 0);
> > +   if (r)
> > +           return r;
> > +   WRITE_ONCE(vinst->queues_up, vinst->queues_up | BIT(q));
> > +
> > +   amdgpu_fence_driver_force_completion(ring, guilty);
> > +
> > +   return nve_v0_5_validate_queue(ring);
>
> [Severity: Medium]
> Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with direct
> IB tests in amdgpu_debugfs_test_ib_show() and PCI error recovery?
>
> amdgpu_job_timedout() invokes amdgpu_ring_reset() without holding
> adev->reset_domain->sem, whereas amdgpu_debugfs_test_ib_show() and
> amdgpu_pci_error_detected() hold it for write and expect schedulers to st=
ay
> stopped.  In nve_v0_5_reset_instance(), setting vinst->gated does not dra=
in
> in-flight submit_cnt[] or change cur_state before powering off and zeroin=
g
> the rings, and vinst->gated is cleared before force-completion and
> validation:
>
> CPU0 (job timeout)                CPU1 (debugfs test_ib)
> amdgpu_job_timedout()             down_write(&adev->reset_domain->sem)
>   nve_v0_5_reset_instance()       drm_sched_wqueue_stop()
>     WRITE_ONCE(vinst->gated, true)
>     ...                           amdgpu_ib_ring_tests()
>     smp_store_release(gated, 0)     amdgpu_nve_ring_begin_use()
>                                       takes lockless fast path
>     force_completion()              writes to resetting ring <-- race
>     nve_v0_5_validate_queue()       concurrent ring access   <-- race
>     drm_sched_wqueue_start()      <-- unparks schedulers under write lock
>
> Similarly, nve_v0_5_reset_queue() leaves BIT(q) set during
> nve_reset_engine() and restores BIT(q) before force-completion and
> validation.  On success, nve_v0_5_reset_instance() also calls
> drm_sched_wqueue_start() on all active rings without checking sched.ready=
,
> which unparks rings that failed boot IB tests or were stopped by
> reset_domain->sem holders.
>
> [ ... ]
>
> > +           /* The stop commands run with every clock on. */
> > +           if (vinst->subsys_up) {
> > +                   r =3D amdgpu_nve_pg_power_switch_on(vinst, AMD_NVE_=
SLICE_ALL);
> > +                   if (r)
> > +                           dev_err(adev->dev, "NVE[%d]: clock on befor=
e stop failed (%d)\n",
> > +                                   vinst->inst, r);
> > +           }
> > +
> > +           r =3D nve_v0_5_full_gate(vinst);
> > +           if (r && !ret)
> > +                   ret =3D r;
>
> [Severity: Medium]
> If amdgpu_nve_pg_power_switch_on() fails here, should nve_v0_5_hw_fini()
> preserve the error and skip nve_v0_5_stop()?
>
> Right now, r is overwritten by nve_v0_5_full_gate(), which still calls
> nve_v0_5_stop() with the slices powered off.  On a clock-only-gated NVE
> 0.5.0 instance where vinst->subsys_up is still set and AMD_NVE_SLICE_BASE
> is off, this runs unclocked MMIO accesses, trips WARN_ON_ONCE in
> nve_submit_cmd(), and stalls up to NVE_WAIT_COMPLETION; if
> nve_v0_5_full_gate() returns 0, the power-on error is also masked.
>
> [ ... ]
>
> > +   r =3D amdgpu_ib_get(ring->adev, NULL,
> > +                     AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE +
> > +                     AMDGPU_GPU_PAGE_SIZE,
> > +                     AMDGPU_IB_POOL_DIRECT, &session_buf);
> > +   if (r)
> > +           return r;
> > +
> > +   ctx_gpu_addr =3D session_buf.gpu_addr;
>
> [ ... ]
>
> > +   r =3D amdgpu_ib_get(adev, NULL,
> > +                     AMDGPU_NVE_ENC_CONTEXT_BUF_SIZE +
> > +                     AMDGPU_GPU_PAGE_SIZE,
> > +                     AMDGPU_IB_POOL_DIRECT, &sw_ctx_buf);
> > +   if (r)
> > +           return r;
> > +
> > +   sw_ctx_addr =3D sw_ctx_buf.gpu_addr;
>
> [Severity: Low]
> Should ctx_gpu_addr and sw_ctx_addr be aligned with AMDGPU_GPU_PAGE_ALIGN=
()
> to match the extra AMDGPU_GPU_PAGE_SIZE allocated for both buffers?
>
> AMDGPU_IB_POOL_DIRECT only guarantees 256-byte alignment.  If firmware
> requires 4 KiB alignment as the extra page suggests, passing the raw
> gpu_addr can fail the IB test or overwrite adjacent direct-pool
> suballocations; if 256-byte alignment is sufficient, the extra
> AMDGPU_GPU_PAGE_SIZE on both buffers is unused padding in the 512 KiB
> direct pool.
>
> [ ... ]
>
> > +   /* SESSION_PACKAGE: {size, type, sw_ctx_hi, sw_ctx_lo, version, fre=
sh} */
> > +   *ptr++ =3D 24;
> > +   *ptr++ =3D NVE_ENC_IB_PARAM__SESSION_PACKAGE;
> > +   *ptr++ =3D upper_32_bits(sw_ctx_addr);
> > +   *ptr++ =3D lower_32_bits(sw_ctx_addr);
> > +   *ptr++ =3D NVE_ENC_IB_INTERFACE_VERSION;
> > +   *ptr++ =3D 1;                                     /* is_fresh_sessi=
on */
>
> [ ... ]
>
> > +   *ptr++ =3D 2 * 4; /* 2 dw */
> > +   *ptr++ =3D NVE_VPP_INVALID_IB_TYPE;
>
> [Severity: Low]
> Should the dwords written to ib->ptr in nve_v0_5_enc_ring_test_ib() and
> nve_v0_5_vpp_video_ring_test_ib() use cpu_to_le32() like the DSS IB test
> above?
>
> Without cpu_to_le32(), big-endian hosts write byte-swapped headers and
> addresses into the DMA IB buffer, causing the encoder and VPP IB tests to
> fail.
>
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261211183129.3936196=
-1-ruijing.dong@amd.com?part=3D6

Thanks,
Ruijing
