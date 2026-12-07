Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E5D606A326
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rLei+s+w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B74410E00B;
	Mon,  7 Dec 2026 09:28:59 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013039.outbound.protection.outlook.com
 [40.93.196.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0579F10E00B
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 09:28:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TSg1uR0K1ay+gwrPq0Q+jvIytu8b0AkE3wH0v5J9kNkhIPxrDBwZymuWMkojasUKFtjk2e2eZmZ139lWAvp3WPy5G/VaxzmKZn1hSxFldXu+p7okDYJnfB3i4U9bTczuAtXNog84a4b+cNbWgwB5KciPLvxDf08QCskBaYapHUq2GIBsjIumrQUOx73IZR/zL/KbLf5IFtEhHIGBKj1m1MpXcX7PPxEXF3mBmOgvQZ4904bu+cfpex7AAZ+b7WfE4+krdHfOxhtXnWtyc1NYczDZWjiw4USoqZca88KF7UNtU19jcJk5dJXkSceeR0QqFg22imUg5z45C9pvDcGRyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bdClBiWgaIiH5s7ZhExEj4kscP9zQDp936eNOEPjWM8=;
 b=TIbtpQImmJJzORtiJHkVKddAVf3z8U+zR6oOiNSwDBicI7RwUUvV4h5ySkiQXKj5BB5uKYZNhNOX+t5B2mk9B77+TgP6c0soxfG8iSrFIfB+yLJbPMpBFzUeOaRp6PszGc3JOlEVzzw/e8ul3nJjTcCbFmgQO3h0ThZRr/jZ262qghXnf6oUMyE8J+owkWOVC0IYO7t3bgs0cEe/JeTqxU7HGgXqBD8WLIYu6zMRYplVbX5zMbv9S7wIukIJ5R2F8PAvPsSmRsO0njoCtWNVoBalEm/q9MsPSHDKuxirOwA4fmZQpSOzANq77Z8O9edxTyVtQNbdQQ4GDU9Tw2qliw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bdClBiWgaIiH5s7ZhExEj4kscP9zQDp936eNOEPjWM8=;
 b=rLei+s+wY/ayT2AerMFvHImxOxMo0AGDAesitNEWmoPyFKOItHev/c9jsYztxp7zIMLEg3f/CgcRKh34aSx6bjZ6ELVAe1IZ5BrhkeYsQDlgZA3s0m5EAVWveBRJonp3UHHK9fxjCSXdmuHZtP1uvFdpAW0jTfu2TfY1qiavnRU=
Received: from DM4PR12MB5913.namprd12.prod.outlook.com (2603:10b6:8:66::22) by
 DM4PR12MB6012.namprd12.prod.outlook.com (2603:10b6:8:6c::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 09:28:50 +0000
Received: from DM4PR12MB5913.namprd12.prod.outlook.com
 ([fe80::e051:956:ca86:c594]) by DM4PR12MB5913.namprd12.prod.outlook.com
 ([fe80::e051:956:ca86:c594%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:28:50 +0000
From: "Ma, Le" <Le.Ma@amd.com>
To: "Zhang, Hawking" <Hawking.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "Gao, Likun" <Likun.Gao@amd.com>, "Su,
 Jinzhou (Joe)" <Jinzhou.Su@amd.com>
Subject: RE: [PATCH] drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout
Thread-Topic: [PATCH] drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout
Thread-Index: AQHdhil3N2pgQH/3rEmqnE0iN7I297dRTlVw
Date: Mon, 7 Dec 2026 09:28:50 +0000
Message-ID: <DM4PR12MB59139F3C95C7474DBA0C2B56F6572@DM4PR12MB5913.namprd12.prod.outlook.com>
References: <20261207090034.20991-1-Hawking.Zhang@amd.com>
In-Reply-To: <20261207090034.20991-1-Hawking.Zhang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-07T09:28:33.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5913:EE_|DM4PR12MB6012:EE_
x-ms-office365-filtering-correlation-id: 13d1f255-12a1-4381-4380-08df544480a1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261021123027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info: LcaDOElSZgSHVSpRdNjfxA6xBGGLJZ9T2CRNePw4EkEdxfJFDi9Y7zRoHPec1LvMNjKJ3YhldQqOIUPokC3nlfAMrmpu+FNL1n4LVvpVt9WaQzcgDHCHpzskhAet3Az9xhfdkBhEvTwdO8I1/hJpd/jrm+LxR7N+PBc2eNeZwLU0bg3qyF5oUmJefi4Qm0TY23uABdD2J/edtidF5fHlKQFb0fGim63uj2FaH/5ruzBTS0TCKTN5AZLoYs8pFYEXx80UvTvNQCBokJc5a4wJdUZd7sS2bHtUNDJp2sIOD4Hau3VaHgNMKBYA8Gi/JvWfXfKHAAZ6XlPDxUMIpDYTP7NLup+YwDd3vCfeoC6p8rBz3LG8TvNzGX3zT+0TGawNVIXz6/gxZOE6a/P8UJiIg5hy1t1VIPo7QU4agoYcMDyrxoaAgwMuTGN9BxCOLhywv1R2b4/yW/gt1KJqtuPNiOOrpxni8M4U6004/LpYVGfBQV9RvXkbrW+AVSDNOUpk/F29kvsKgNXO4RAnhE7WorJrZB/2p4VK/Gv7od5SqkPuBUgAnC7yPxzR0aIPk1zfwuCn7V2gFmFlNw9SHSGgFvCkkNU0BfwpSjr1ZuwM8chbjfQhgS2oyTVLMtb1LIMxS2K8VuLCU5Ud8v+S8mjDefYqkYox+C2IRlw25Hy8aUZmPiHPYP9GsA6L0d5ar8IB6CAgKoYiOt7qqNrmnU+KneNOsy7EQwBmmuNhVteFty4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5913.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?IsxOKiZz8Ba1hgMNxnqyXIz4U1UjNHfZ1xIJAGa1CmynChpYM9I+5M0fjxIj?=
 =?us-ascii?Q?8ITR1QxZe+0QQnRI9VAkgQ5fSafUhj5q1NzUdhL5Ox29/WyldPHhF/GIFOY2?=
 =?us-ascii?Q?/ZFI/IaisHiji16wDe53PKmCJ2FNPlpzbJT5OWgjn/Kje8Uk4KbUkq4Z7lZN?=
 =?us-ascii?Q?jiEaODDIdSFpCSOh9CunO0028Cbd5TETFbYN593Y1XWGsUvAUEu2blaHZo15?=
 =?us-ascii?Q?TvdVYcZAzCD81fUHPZq63rxlHuKsD47TySHTgD+tyLvMkiqhBFoedjI4n/1N?=
 =?us-ascii?Q?1PR8WxnthBLLfOYhoCW9gsPwsb/dJWN9iKsLKiQmJy4BUIf8EaYufJQfKWaQ?=
 =?us-ascii?Q?NgH6St34i7Ydb0bq6K1IUny/89K/Qp6fZSepCltq0fGZ7XnzT8Y3FLkZOqGj?=
 =?us-ascii?Q?HL0tWLmHT8pvggmygGyHA63ocI3eut+ftuWBgN+ObSoB3ar/5zJ8UCapFZ5I?=
 =?us-ascii?Q?AjBsg2x5RSAkZfY9gFeGWfZ3nCj/mX1rVxCoiOpHFjhF79FR/ErBWWAGPOT6?=
 =?us-ascii?Q?VyDsf5GUenLxJjj1vqBWjlS1GuJ2pQ2f5v5cK5inAh0D4+OAGI66YiMSTzoa?=
 =?us-ascii?Q?3UcNpNGZg7k1oSi0nI0asHvEGSrXhVHIfgWapmTCJTIWKZvxMP1ssShjo6bV?=
 =?us-ascii?Q?vYD4QWpeFgIzJX+WwD9nfRfASRQSGBmQXR8IcadrQ7Ko+N71z+VV7PoGRaxM?=
 =?us-ascii?Q?CgtSskavhRe0kn5Oa56s6t2AUh9Otgc2b+G9pZMXsAl94zqG6Kzlv4CZJckM?=
 =?us-ascii?Q?w7B2HI4pZU7KkkdoJjs7aMLrM1GfOKSYLinPxTeJFT2D5yPtfOis7xfNLAOG?=
 =?us-ascii?Q?Xrk+XduZ7Acg1IxLxPW2oJ2fLFNmg79uDDUoITC8+VX9rpAlQ375nyVsp5+a?=
 =?us-ascii?Q?3oGYZrLM5hDaJ53Df6mHV1Fs33DcEKu5nNOOtTX0vkaIR5hMlAr4sugY2vai?=
 =?us-ascii?Q?FTQ7o1R8XxvpkmXXYrUMfarhC+TxIOTREEd64FOYCJE+oWQbTfa95SRYzkIr?=
 =?us-ascii?Q?iOElh4MWAXgk4P7jKlLvJr9Tpgw6hVqjwp81iGVSyfpFvNXLUb4JoORKywdj?=
 =?us-ascii?Q?ZjPpypWYcn+Kg+CeKv1SIeoMBaoPHjvZmUsg++yWGKDPil26ctYIe4Dtk7b9?=
 =?us-ascii?Q?z14m/gQuy42Z478KbfdU1N7aZu/zATVZCBbX9vl966Kfh74Hjq92WWWNYycY?=
 =?us-ascii?Q?FPigeOQo90SvimLhNwP4qEONqamKRZcUMhatQ5Uj4kuk0G3Z5xzwGZu8xVHr?=
 =?us-ascii?Q?8I2AP06GikpHpXqp+vw1Ia6X+zLKOmyz8gDvVAFSTHLAHCgxiQlYJDMW7MP0?=
 =?us-ascii?Q?g5YfelELZ/NcY9u51oDzy7kO6b++U0Ek1oyrmNJ0JfwAHbb1MWeuVj3GfCGi?=
 =?us-ascii?Q?XVCYb45QPy9XVZ6pNSu9DrLPKGokdxNVQtLasCpp88G/5JdC02b1b1p/Rmvh?=
 =?us-ascii?Q?S5fR2n4OwmMppyTJK3eQ3Z4D17MjsJXoP+kgXd/nD3MxOceR8Tjzj+H570me?=
 =?us-ascii?Q?zPaHQnqnU3sXk+4CGREgkpgJA1RJPj00KIp/z63i/DwstvUE3RbnKLylnsMv?=
 =?us-ascii?Q?uL1qkMiWo5fOSR7JxhUxmGcChhkJDcJctmM789LMhFPpzxOgiPQTVFqCPB04?=
 =?us-ascii?Q?uua2EhmQ5s9ijzXOM6CGDk3ev71OOZsWWsYRK1GHwLr+D4FOX2i3AarRL4XX?=
 =?us-ascii?Q?MzZAdvSXMJqnItzFhvzMLkHNnaE=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5913.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13d1f255-12a1-4381-4380-08df544480a1
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:28:50.1873 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +RYLfSBqq9GfM1izsmlTBBcq+/Un/MiqptuwlQ5i9BNEujuD+lHUrb8TYxLCxWA6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6012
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Le Ma <le.ma@amd.com>

-----Original Message-----
From: Zhang, Hawking <Hawking.Zhang@amd.com>
Sent: Monday, December 7, 2026 5:01 PM
To: amd-gfx@lists.freedesktop.org; Ma, Le <Le.Ma@amd.com>; Gao, Likun <Liku=
n.Gao@amd.com>; Su, Jinzhou (Joe) <Jinzhou.Su@amd.com>
Cc: Zhang, Hawking <Hawking.Zhang@amd.com>
Subject: [PATCH] drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout

GFX12.1 RLC autoload wait loop discards the return status from each XCC. As=
 a result, hardware initialization can proceed even if firmware autoload ti=
mes out on an XCC.

Return the first per-XCC error so the existing hardware initialization chec=
k aborts before marking GFX powered on.

Signed-off-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/a=
mdgpu/gfx_v12_1.c
index 2b38a88c1816..81d390a5ea83 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2017,10 +2017,13 @@ static int gfx_v12_1_xcc_wait_for_rlc_autoload_comp=
lete(struct amdgpu_device *ad

 static int gfx_v12_1_wait_for_rlc_autoload_complete(struct amdgpu_device *=
adev)  {
-       int xcc_id;
+       int xcc_id, r;

-       for (xcc_id =3D 0; xcc_id < NUM_XCC(adev->gfx.xcc_mask); xcc_id++)
-               gfx_v12_1_xcc_wait_for_rlc_autoload_complete(adev, xcc_id);
+       for (xcc_id =3D 0; xcc_id < NUM_XCC(adev->gfx.xcc_mask); xcc_id++) =
{
+               r =3D gfx_v12_1_xcc_wait_for_rlc_autoload_complete(adev, xc=
c_id);
+               if (r)
+                       return r;
+       }

        return 0;
 }
--
2.17.1

