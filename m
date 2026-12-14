Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB86606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0sP7cqY/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B013210E404;
	Mon, 14 Dec 2026 19:44:04 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011055.outbound.protection.outlook.com
 [40.93.194.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B891110E0C6
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:43:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e+I71kaNzxUNLdBdDv/H8ersCPgO5Zsf/cIHJ246MTxUrywvxAUwwfmj/PZSkQw9xqUVe9N1MsuRDWbpxGnzHDOLyod2U5qejRtXm+T7r71UQfZjnevuGa5wzn3WYX+b/wdOm3mJ6UdsZwP3EH7G1/LS2R4eWjRYR5UKlvGC9uRgnFgPau5cBhu9p0qwcNERX3bLJzNZd6NN2tDL1z/vH5akuaJHMTAikgCI4U34NFxWdgPYiorCkt6bRcCkutD79XdICCKVRJAsaxCS42LY1EGAeg/K0fxqlevFv/lhbLXt6bGbqM+CgMma2+zdlWC0u+iL0BWDQMwgTJ2Z/Za7QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CIPUgzi7iI5ExSa2S2Qpd2Bjmco9+awGFXyGviahzhw=;
 b=E1AG3FGj+MOf2pet84MsYeJhzW9Q+m27S/SgoqlgXLJq8Ydj9wFI64RikZ5BjMz1qdtaOif4cZK7sS3dDljQCv9BuuuknSYj8hnS/Z5//q4iRFnvlOOJgFDuTplywqSb+LKeZTuhC6Sn7AhfnBVv8I5rTSJhdPzKDBsbAbx85VbOQdi5+SkHTp5F0TFJF0sn5OFtBmECDCqbJ9eti8Gxib9XocgGcrdEa1ZH1Q451q3CReXSpcITgVk92jxxtZreHqgUN28W/GI7eEsbDpfmuGG+ghZMrWU4TfzY1yRirj9ZeHuM773Jsy6gEi/xadV+6VEKTdWvFqpbtINvdOrPsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CIPUgzi7iI5ExSa2S2Qpd2Bjmco9+awGFXyGviahzhw=;
 b=0sP7cqY/RodBYJWI2AOwZZafSNt4O7I3Vhf5zFiWwkaVfXtYlgJu4lnOyOV3pFQ4BTkEn3imwCgSVHOLKedkXNx1+UHVsmPjlKXxXF1a+fp2rcIJFWu6UOtP4ptWlrRuXGF+yJtuFIJ5kxT5xiGvcB8eMKfCmBogEECEuf8wZHI=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by PH7PR12MB7356.namprd12.prod.outlook.com (2603:10b6:510:20f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 19:43:50 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 19:43:49 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "Yao, Yinjie" <Yinjie.Yao@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Yao, Yinjie" <Yinjie.Yao@amd.com>
Subject: RE: [PATCH] drm/amdgpu: clear ring backup pointer on init failure
Thread-Topic: [PATCH] drm/amdgpu: clear ring backup pointer on init failure
Thread-Index: AQHdiwN75o3pN3kPI0qICklKMiDjv7dc8Lug
Date: Mon, 14 Dec 2026 19:43:49 +0000
Message-ID: <MN0PR12MB5978E9C180C29A21152F15B995502@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211205830.2259439-1-yinjie.yao@amd.com>
In-Reply-To: <20261211205830.2259439-1-yinjie.yao@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-14T19:43:23.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|PH7PR12MB7356:EE_
x-ms-office365-filtering-correlation-id: 9732ed4f-15ec-4cc2-2a80-08df5a1a934f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|261009223027099003|38070700021|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: chU3tbZdhemNQ7dd6oA1Z/uYh+tA3wnIRmiKiMLT79XeshZjhsqQy9ceufMQtdqbz80yjYKKPiXQ/SuOhTbhoi/q5ZRzun0PJxe1ZDJU2lkd+0TrMg3kI3Y7K3oow30lVxm2E25LXkBr9cDrrQphCw3JEDCfnWJdTaEO9/nRxCfJzm/d/2+MDus38SQh8s1C3qAVZFJYpBoxKIQC+6LAElE9mQ9jlCAXtH6kQPte3YNWCsp00paHyKhGrMhs4TgCXVnbvUa+FFljOsvHrZ5WDAP02GpRqJlYVIyIrKGvp9i28+MyM4UoMVhPVhtE4omEmlgoFFnAG9aUlvJqFtx8c5NuhM7FrTfXELvFgpvjWWizP54IVZqswj9AxArJ3qcB3/kLjZXbVVS4c7H2L/PUGs5SI7Xxo/FbCOqGOUwR2TkqU9otZo2H0+AyPUf722EPLf4QVN+1jF+DgrHrpmJy0MzoxUzKKdP+DSpFyQWwM7+IMg1sQz+Pdg8YYDY1P1BcY1OXNzxufNU+eECV3djaQ6i1z+vCGVr7R8O8wcaBeuzhsLY4ac1BRuBwGAkSKXou0S4gxUOazWBY4nGW8Tu/fF+Gb8YdF30V8ttSo+jrLePkvgLTBQSlhyzMbIBJfOFZbHupu++HvCAmqBW8qyyhTsvWTr7Am7bqzE4jwOU8VpaYvfIx0kRG2GZNi25xN+OoFZSBeMZ9Nx/ypLDKKYvu1N7hUoeH5cb3+Ao9TnUBBrw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?+vSsMs428f1AAoT6SnHXD6Ju02HhOBOfj0dwPwiUroOOlGicyuu4NveH4mDX?=
 =?us-ascii?Q?lHsfC6rplJ5+UoPcHIwkYTRZH6R37Ls79z7eoWyjLAUZK5dy5CLb0q64uFIC?=
 =?us-ascii?Q?pDHHm1CQth12UUUZzhgSakjXbrAtAW0w7snF0AMdiuarggnqSFweUz0Vf5D+?=
 =?us-ascii?Q?dLzsulAkBKUBGwAKpShIgN3zsy0yzOdq6pXMdO5R2257PDITlwy7MV3SKbwa?=
 =?us-ascii?Q?L5s8rOe4wqxPrC+oWT2kN5BPgVwwRWF+IvR8X6bGFPo91x6aVOfPVsaBOj+B?=
 =?us-ascii?Q?bO40W0xZ+e4kxcZYHBp1nbbXqbAS/Or2vDS8vWQX0CJSxrRZGFHSgarYNv/X?=
 =?us-ascii?Q?6Fcv+h2TfB9d3FeZA4bPd5Dv+k8G1hps8GNvDy+rh9m2SwKBpj0+DFKb0sv6?=
 =?us-ascii?Q?IaTpQs8yuWKYyYMX/CHEODkKGeYszb7uyCKPGW/A08/cpuedWVjWJJlnMDD9?=
 =?us-ascii?Q?c0S1XS7D3oakiCI4k/WcA56hlLqOWiKuouLHNOB6sUFRm3jMKn4sioILpSRW?=
 =?us-ascii?Q?i0kEFHXCQpelOzZrtL7xpyCeOc6eGMsoM8nDCXXlvYXACw5HucxS6VswO0OO?=
 =?us-ascii?Q?Dq6dt0CzUsQ4vihApn3iV6ibnZsu+d9gE3nX2GZVLDOS7cAamq4iWu5Dkkxz?=
 =?us-ascii?Q?jRqyal4TkMesc3lBZ5XmDD4Wkp0CRuz21d36ljqkgjQPKKbhzZXLCbD1S22Q?=
 =?us-ascii?Q?zOE8EbmiAbTrhrq6Bg0rh1Ud3UQyy4GxU/8LJVNJju0mFOKvGrNsn9HdBAB/?=
 =?us-ascii?Q?Lmf6V4povKlRFTuZCjjm+PnZTzwEOBuXGjP1iFgBafX8/H5sT1fEz7R4CT0s?=
 =?us-ascii?Q?NRwJkkPY83t7VSv+htG+myIxLcYOeoPa+kOxBDWX1lCoYc2azqLxcOck5G8I?=
 =?us-ascii?Q?7m1dQK7+fTEochWpOLA11Zh0xa0+g12WFURAj2rmET2BGXh1ym+CVxpbPLOQ?=
 =?us-ascii?Q?5mlb1LgIlJCufesCuH2wgDgZ11h3F4A23GpNY0YzJ2iR2BKIlFNCO4u4UaAq?=
 =?us-ascii?Q?Rb3rJMTssVW6Tk0HbwYBWvpKJeirMR8gulF8zPkLTe6tirDpad/7a/Q2jKFr?=
 =?us-ascii?Q?DfLOce2Iad2i5x2P0s/8ESAJzMHkdIJFQv9I14FFjSbUrfjkCM1BlIQKWKUB?=
 =?us-ascii?Q?QCM2Cs3nyravpVzeLHg9XUNr9iy0Oa8QGSFS1jP4Sfqw4wbZfvCanklHh55D?=
 =?us-ascii?Q?ORh2FFV3L1xltK9IvotUNvRVh+lz4p+iyAwTz4vLqSrZfQ+YeOIUlEj14C2m?=
 =?us-ascii?Q?Uocyzku70lUeDBd5MNbeYKQ0ft6yJu8h8e9jNu47lLxJjaf/HAafk1cHH2VL?=
 =?us-ascii?Q?YHb9jtbpLu4B7poAgtV2HF++ezyGn2SN5epwDkBv3EMdQYfLKD2X3iVib7ib?=
 =?us-ascii?Q?eDHkRle0JT9rXZNBfaMULmy/Yspk32nFdp0OGP2gyTuKJLaCk+8H00/uxXmy?=
 =?us-ascii?Q?WJ8FiQoZnldalnqexTQYgVky0x2SwmULssD2iYypX5nAKj0NBV9XEiiyLYEn?=
 =?us-ascii?Q?KN5/24y7mbj0M1g0yNwqNNnPgEuM9V/wqdte97ExxqQ4tWkK1m85QXxHLxLB?=
 =?us-ascii?Q?vIUngZ9kWE48bxl2GNgJP3xtYU2XL6tQcahWwcOp0Q5enEyLacYk0j8v5XeZ?=
 =?us-ascii?Q?YnESseJ9gK6kyTCKW/y6mVa0khfE1m1RbM+sUz0HA8dHv8Cu9G+Buop5Fwd3?=
 =?us-ascii?Q?p2SWINbMWyl04rybjydu2gVAQSi90gGDLs2GvLKKldU64aqO?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9732ed4f-15ec-4cc2-2a80-08df5a1a934f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 19:43:49.6444 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wgMan96okusQajHVAn67UKgVMCT3T1DXMpWhtUYMdaJvM8cdSvbCS5DAHgqiziBo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7356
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Ruijing Dong <ruijing.dong@amd.com>

Thanks,
Ruijing

-----Original Message-----
From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Yinjie Y=
ao
Sent: Friday, December 11, 2026 3:59 PM
To: amd-gfx@lists.freedesktop.org
Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian <Chri=
stian.Koenig@amd.com>; Yao, Yinjie <Yinjie.Yao@amd.com>
Subject: [PATCH] drm/amdgpu: clear ring backup pointer on init failure

amdgpu_ring_init() frees ring->ring_backup on error but leaves the pointer =
set. Clear it so a subsequent amdgpu_ring_fini() call during error cleanup =
cannot free the same allocation again.

Fixes: 77cc0da39c7c ("drm/amdgpu: track ring state associated with a fence"=
)
Signed-off-by: Yinjie Yao <yinjie.yao@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_ring.c
index 411c74802d20..e5ecf0c0d538 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -356,6 +356,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct=
 amdgpu_ring *ring,
                if (r) {
                        dev_err(adev->dev, "(%d) ring create failed\n", r);
                        kvfree(ring->ring_backup);
+                       ring->ring_backup =3D NULL;
                        return r;
                }
                amdgpu_ring_clear_ring(ring);
--
2.53.0

