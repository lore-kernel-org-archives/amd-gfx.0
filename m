Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA68606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aN1kR4PC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFEC410F237;
	Sun, 13 Dec 2026 17:40:32 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011017.outbound.protection.outlook.com
 [40.93.194.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 273D610F237
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:40:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kXwFADm9lr7i6ndvk32yi9jmoaIcF9bbU/BHnF+WjiXTcYlCq0mOVk/LMTnE8J+95o7UFuZMnAAnWmXyoYcxKCll6pAUyofaSFPyWKYkWv2098gRdlQIIB3O83RPfQn2ziIcviu0rlBaaDMMW5vaYL4RpEQ6oKdhIJmBorP9ciOTiUZ+nUM6NKgOCAFpyeAxHK19Am7FwXj61l7b5visuCRY+zOykSkElBwXIiBIy/EJUvwSQ3KsRrn2NE9uo8/7SFUhLsCepnw0aV6fOC+FPkLiAdPTixVOGwwqA33dT38rzH89wD7hGvhRPtXhh+A2/CVRyd9lI2xYy8ydDGTFug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4C6gmoj3mg8Ryv9npM7NcGdd0Us5yR+MrZOsHn7jRy8=;
 b=Xhn8oWzGmdkXZPSTh/m3j+HBwpBunbgkbNX3XC9Kw8XoNWqJ5UkDEU/N4lmQRMHpPdPOX5i2/04rtyhn1qO/wAMzJGblh/cvDPoJHqPgo4WP+0al+XBrWK/TzCS1qBq1DECrAK9ygg5sRVc5fFUyM35NQTtqzRhSPf195bTy+CGq5WEVKoYvKAIqJ7RTb6C9f0BPwhIFdC/WXPrdyGMu3a0P43iC7zg66c9XwBq1yr/Jozt3hrNKjRTE6qECmNw2stE/ixhfBDIX+uyRSBLFpEFds8YjDmipnpewIRyxs7PDd2eWSnHUkM+hMLQIcYTT1GlREzPYSff808Fd3xSl2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4C6gmoj3mg8Ryv9npM7NcGdd0Us5yR+MrZOsHn7jRy8=;
 b=aN1kR4PClgpbHotAmRM/xoqJLAwzvHqV3BXOJ4N1PXwNO7fXeJcDRlLVr34XBaJzOYRT9eZRNrNu6G3uMAJ1ecetQq9OHiKyuGu9O/FvO8dTjyFhxRbd4G6Hv+F1mUBWHoWdu1IbcLyDRRtf3XCF/LOsX65pWpW/Gxqjb+l2l2o=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SA3PR12MB7950.namprd12.prod.outlook.com
 (2603:10b6:806:31c::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 17:40:07 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 17:40:07 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v4 0/5] drm/amdkfd: argument checks in the GPUVM memory ioctls
Thread-Topic: [PATCH v4 0/5] drm/amdkfd: argument checks in the GPUVM memory
 ioctls
Thread-Index: AQHdiyj+XVRMYMoWDE2rLjM87mV3lQ==
Date: Sun, 13 Dec 2026 17:40:07 +0000
Message-ID: <cover.1797143530.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|SA3PR12MB7950:EE_
x-ms-office365-filtering-correlation-id: 5c21e0e3-3842-4942-3349-08df594020bc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|38070700021|18002099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: rN5rNcG1BOl31gq4OcdMtBFU1gxnIrd8jgzT//TaJwj/7nofyTSrqGCC6O4EtnMHSUWy1mkcC185zepZwxfkfuCBTEP5awX22BxmVivikfvXcqHfu3hkWrjcHiNavDxICiS8ou36jlLIiUTrfjyqLRELfeZwQbg0qJlph4hIg3eIIjU2cruvluJYTfroxq5CrWBR/RyAq7X4IfbnsAUvzYziqZ4KVilg/W/FTLYqrwLe21yrFuM6mULmeccAgfLAruGUDRopmiLozXVFZCM3G4tdbwBPUDCPLL4OrSckmxFIdXc3Oo9ZKbi4e20eDuAZujYq1lNiV6KcuigzmIFyyAFDqdSNr1mFIaj7SDMFQQpD3g479qWaxW9hzeF7HmLLiaNCwlPPa2SLNioEeT0ZZqZqXJI9wz++JcHfjakzkfBrDYCgiGKnWMY8bvaoKhluEPx0QmNXUbfNVICVTN8drDFfTgu52lP8CmpJjm0OpT58wbEyIhWBxt2T+0/16wH/mmL/qN9to4P3MRNXHRaAbm8X5/0FO5a5UzP5KMc+m3tFu60gvCbhkSbl6FZg8essh/GYiHUVHvTEc3j6dz3fPX/cPxtPv4qLTwpgOvHzBMsua+uUShO41dArUq1lvqTFr7nRIcjsocA8AAjTt2LiU65nHOP16gjt6kPubyuj6KfCzdzbpizf9p22CgKiry64
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021)(18002099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?N+uoIMfl+v0j4SaxN6ftJz+z0ole8XoQr5sJ4LpKdTCjD18PrFz/Ck1zP7?=
 =?iso-8859-1?Q?9nVxm0/d0dZ4gmkN4DsavYA7UVbUn+V5SxKaGSj5FruasVpvdTEecO4NGP?=
 =?iso-8859-1?Q?0bOakwJjvpxpDQqRH1SQlYB4kI1iaJFve4BKbUHa794MszaDn85U/2qvIA?=
 =?iso-8859-1?Q?3nWX5c+AgEp8xh5btPTymgCY8Ct+3ZSsgSHPVShwDG9bDmQPR4C/pEU/3d?=
 =?iso-8859-1?Q?qOoOoAeTk9leIOLNVvVjR4PR0gO6PS4SsoPRt5FuaAnRYMbgEVYuBMotyU?=
 =?iso-8859-1?Q?Jwn0QwhAK3wbZOQeFny8U8nMDjk5DFqtI5QXe8EQemKN+PBM9zTElMO1/l?=
 =?iso-8859-1?Q?5se8voyXpsrEbX4rGQfVBhUPTWgop769wAeP1zFsHicedovf7QYTAyclIc?=
 =?iso-8859-1?Q?itJLP2RzXMxPOfoptLu+3oTw3TczS9nTrd3+SBxuVWqtc8k1GLqYamBzlK?=
 =?iso-8859-1?Q?OQrADur3YPOgT9++H6m+iNUj4GbmVrbMnouRmFvlC0jxf3RI4yQ/6gd6dO?=
 =?iso-8859-1?Q?cIr2EHbndjfh2HJYEF3Y2lQYgDBguj1obmmbexWzy+NV9yPfIYI5wJMA12?=
 =?iso-8859-1?Q?URcBWYF5EFHA+RzBMBgzr/NkorwB8fctT4pgcI5w+ry9qHhJgeRSTjMQ9c?=
 =?iso-8859-1?Q?oF0CivxVRcWHY8KjgiN6qpek8BvTED1l8n94DQTIh0lySXiY6yjKsdKNbn?=
 =?iso-8859-1?Q?NzG8YC6hljfNKgPmSizhpq/WGe0TFurRudy4Upk3tFBFaG25WSBQFj05m7?=
 =?iso-8859-1?Q?mFsuU5lOhuGUNGWvybKfkHy/TjUR8HGsZpTyHf7JNIStX2cPVOFDyfNHCH?=
 =?iso-8859-1?Q?pQ4Vu8wpxhnmNkoI4+7OTTbgxkPCAzfIX4uGZDURIKFGsAJlw6+8u5QNQj?=
 =?iso-8859-1?Q?f5s8hX8xt7T2ig7urrHLHruzfOdDb/OwwFgm0jeZYvw2if/gQIyn2qIGqv?=
 =?iso-8859-1?Q?A9RMrdzMB7NbnUQVggHD5t30EHxf8YmXWTdwm1PNeXa3rwT2KIwcrYFLuc?=
 =?iso-8859-1?Q?OSx1LKYLJq1BHiuVDmMnYteccRkOtdFEniXvkd3ewWmhy8xa0YG2L6IvVl?=
 =?iso-8859-1?Q?eiH4elVEcUEY5e66qWCLUj5nHoSH6OLFxUCqB7dXZGo/ztMnHhiWoB0jiG?=
 =?iso-8859-1?Q?bYHwLPK07puEPwDFAV81+lgwCXkLzhQ2kmSbSJmgCw9hS57Jh5gxuVTlHC?=
 =?iso-8859-1?Q?A+eNfRXWMxMh/rCEyVExdhzxLR9q/NXe+Wox36eXlF929TZQJBlSl2xIxw?=
 =?iso-8859-1?Q?NQ4xVYJcEiKUBd4y6LghATgnaaX0uYP9+Jkq1YFIEASFpz8uH80FnG9W0P?=
 =?iso-8859-1?Q?cCRx3o+OB0vt29DbwAS/X5tLJE3NuXGJUeMTiUNu1Am7lYECkpIub5FAnu?=
 =?iso-8859-1?Q?Z/3+lgSVin5JF1EYemVxAkMon5D3LAx7zA5svbC+d0aP8S45jt1GZuuQAa?=
 =?iso-8859-1?Q?4Yk3ZbGq/2NrjUadzqo64aTS5ju/jIJZfZ8NLsgCN7sk8Nka4o485t7Obu?=
 =?iso-8859-1?Q?jmFsVTRMt8VSrooPneu3kfklvAKbY7lifLR46N3U0xT04d7NMVFwULBZXi?=
 =?iso-8859-1?Q?D47MrPEwpuh+CuSiFaS81w7kyMyJjji3onntTQd+B0qwKWUmGv+b1o8pp4?=
 =?iso-8859-1?Q?PIOFgkCQhEAuaIB/CiZ7VGqYzOCb1YH456qgHyCnL526cXOfjvevyPRRxG?=
 =?iso-8859-1?Q?MhVtATSaxtgyVHkIfeCB3hg/UL2zLoH6H5C2a1qUsGLb99qwdQgVkbxTqd?=
 =?iso-8859-1?Q?X4W/J7IoeGcBC5KtgzSW4Tuw4T1spXXUaJN9u+6J4Bzhvv?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c21e0e3-3842-4942-3349-08df594020bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:40:07.1383 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QxzkVvb3caEUBJ90UQd2HNusX1b3DNmhgWaRtduYnaOos5gUMTzESX/g3my4Zbve
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7950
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes missing argument checks in the KFD memory ioctls=0A=
that any process with access to /dev/kfd and a render node can reach.=0A=
=0A=
Patches 1 and 2 make MAP_MEMORY_TO_GPU and UNMAP_MEMORY_FROM_GPU check=0A=
every device ID in the array before any device is mapped or unmapped,=0A=
and reject a device on which the process never called ACQUIRE_VM.=0A=
Without them, an unknown ID hits a WARN and the call returns 0, a=0A=
device without a VM leads to a NULL pointer dereference, and a bad=0A=
entry later in the array aborts the call after the earlier devices=0A=
were changed, without their sync and TLB flush. A rejected call now=0A=
changes nothing and leaves n_success as it was passed in.=0A=
=0A=
Patch 3 rejects AQL_QUEUE_MEM on DOORBELL and MMIO_REMAP BOs, whose SG=0A=
table would be twice the size of the BO.=0A=
=0A=
Patch 4 makes ACQUIRE_VM reject the render node fd of another GPU, so a=0A=
GPU can no longer be bound to the VM of a different device.=0A=
=0A=
Patch 5 makes ALLOC_MEMORY_OF_GPU require exactly one of the VRAM, GTT,=0A=
USERPTR, DOORBELL and MMIO_REMAP flags. The code that handles the BO=0A=
tests these flags in different orders, so a combination makes the=0A=
domain, the memory accounting, the pinning and the mmap offset=0A=
disagree.=0A=
=0A=
Patch 2 depends on patch 1. Patches 3 to 5 are independent.=0A=
=0A=
The series is build-tested on amd-staging-drm-next (W=3D1 clean for the=0A=
touched files). Patches 1 to 5 were tested with unit tests on our tree=0A=
(each fails with its patch reverted and passes with it), and patches 1=0A=
to 4 also with reproducers on an emulated GPU, including the partial=0A=
update cases of v4. Patch 5 has unit tests only.=0A=
=0A=
v4:=0A=
- Patches 1 and 2: the device IDs and VMs are now checked by a new=0A=
  helper, kfd_check_devices(), over the whole array before the map or=0A=
  unmap loop, instead of inside the loop. The review of v3 2/5 pointed=0A=
  out that a device without a VM later in the array still aborted the=0A=
  call after the earlier devices had been mapped or unmapped, skipping=0A=
  their sync and TLB flush; the same was true of an unknown ID in v3=0A=
  patch 1. The commit messages describe the new behaviour.=0A=
- Patches 3 to 5 are unchanged.=0A=
=0A=
v3: https://lore.kernel.org/amd-gfx/cover.1797115442.git.praneeth.vallem@am=
d.com/=0A=
v2: https://lore.kernel.org/amd-gfx/cover.1797109217.git.praneeth.vallem@am=
d.com/=0A=
v1: https://lore.kernel.org/amd-gfx/cover.1797102002.git.praneeth.vallem@am=
d.com/=0A=
=0A=
Praneeth Vallem (5):=0A=
  drm/amdkfd: check every device ID in the map and unmap ioctls=0A=
  drm/amdkfd: reject devices without a VM in the map and unmap ioctls=0A=
  drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and MMIO_REMAP BOs=0A=
  drm/amdkfd: reject the render fd of another GPU in ACQUIRE_VM=0A=
  drm/amdkfd: require exactly one memory type in ALLOC_MEMORY_OF_GPU=0A=
=0A=
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 17 ++++++++-=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      | 37 +++++++++++++++++++=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_process.c      | 22 +++++++----=0A=
 3 files changed, 68 insertions(+), 8 deletions(-)=0A=
=0A=
-- =0A=
2.43.0=0A=
=0A=
