Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66EE606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 11:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C2oE+PEC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BD8F1127CC;
	Wed, 16 Dec 2026 11:41:50 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013011.outbound.protection.outlook.com
 [40.93.196.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B54951127BF;
 Wed, 16 Dec 2026 11:41:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VHogxaZE7Y6uPmbNo0X0yrA7cozR0Qp2c0xr2OsnjqpiE1hDtgZ1BYMMLwG/dELvid0NKOJY/wb0g1emzRWh53A1GSPC0S6+NeOpQRuQlZQ23h1MS3IvIWCKQD/q35M28QA8HsvSNXDkpPEM4kCAyJ2sTl/m/W5nffLu9nDfPIqZwBoCmY4erbi9hm+10syHWb+22lABFB/It7c2KZahiLwsDRt/S4DDRpOpF+CHeQoLFi4s7/XW3n6CBSIErlQaNvAkPAJqZjBd+ZqPhQYqMMJl26aL/M4vfAo6SGcw6Zg0nnpLFjPCRdZcD/VeYoVgZMhNJj7oGXnn2yqEE0IKxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YAypx9V0drf3sFdV2uSSE2DfSp1PruHMd8vq7Q20q+4=;
 b=gmDqwwRxmRGOeMeaWxrk4Nu9KLWuyK4CA8NVlI45dgSOky5gjgc23STQwD4lC2jGySa5AaN/VsLsKmI88aJfMBcrqeXs3POHZT+ssLcD3rxx9kax3C8/ZPFYtTLWhlevl2b781AyJuQte+M0fAWrWZe5QEfkdLh6Z5eoaB6IaFKd2TX6s9rzFgTTHbYGUktSe+OuB12wa5jX5O0pHnkWQ1ZOJe4LdrfIVsKBYI7Tx6Tk8myzcWRz+jL9DO7oZKx/oG+A3E5aomduk9p/V97hCqyknmXIQYsSkFH7RQEFtOInPjnU5Ei1aTB8Bb26adUVrfkSKJnP77bVpaERSoojeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YAypx9V0drf3sFdV2uSSE2DfSp1PruHMd8vq7Q20q+4=;
 b=C2oE+PECDWt7ACr76V05u7gYyJsrB/sEgglZOE8O2/KgsIv6WEGOVr9kS/9Hj782OxGDW8rqgdCPodpIpxExVMWfKIeLoIPYvDreHPEMo5a2RAIRHoTzbnLE50ZRTwjajR5RnF5MCATYssxG5gCzGGLrPMNgSZqLTIn6yOeuhTM=
Received: from BL1PR12MB5302.namprd12.prod.outlook.com (2603:10b6:208:31d::13)
 by PH0PR12MB7079.namprd12.prod.outlook.com (2603:10b6:510:21d::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:41:40 +0000
Received: from BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029]) by BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:41:39 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: Ziheng Wei <zihengw03@163.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v3 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll on
 disconnect
Thread-Topic: [PATCH v3 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll
 on disconnect
Thread-Index: AQHdjTUnV2mpJVRIIUmdoLvJg+pY9rdfimWA
Date: Wed, 16 Dec 2026 11:41:39 +0000
Message-ID: <BL1PR12MB5302A33254D66B388E2808388F5E2@BL1PR12MB5302.namprd12.prod.outlook.com>
References: <20261216081159.412983-1-zihengw03@163.com>
In-Reply-To: <20261216081159.412983-1-zihengw03@163.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-16T11:41:36.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR12MB5302:EE_|PH0PR12MB7079:EE_
x-ms-office365-filtering-correlation-id: f2d28f38-30b4-4906-8269-08df5b698ca0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261021123027099003|261022113327099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
x-microsoft-antispam-message-info: D6QiG+NAeyXCUqTsc94AqJQry2/3MyuLZM9jUT/a0yYLtf5YgPPMFr57AK7jLB5kNDmfi37LdOxetY00bVFMBNSlBwmlgss3COszATwsxReb1VwOvPFkRmMUQK+T8VWNRJFD3SFvGL9QcNklqCINl2XeeBQS/KNoChljxYGOF8BQ+Jj73pfOL/ZaFbrbkLCm2dlesJeB7/NhAEOOL2E+uP1BJWMDGwU0c178KXtH5mL9bQN4wvPi0CNGQQCtfSoXSDKxudH1fxwpvWmybLWAnY36z7vrIT6BzO31KfE3D4Kks9GQISy2VlsXk8lralVb2kNiTv9WYw5IrDHJEFDyrudCHqNV81VDQ6hHqlAczYIGcFONpe6qzqM7KQaU/7YlQ+Xe04nDsnYlFbrDKvTWWG+vK2vpdqY48eZZNj6TAkSHYJaF20tOTrCho6lg/cMQxtsoDMtPbfTEBle2B/OtQICcu4wWCirI/CZY4RsVWG2y7chZHMDijQFr0QHlJVq1PjeW5VHY4WW68484HCcKJqs7PBhZET0MKrOZgVgs/mYxuufh2db7BnbtbormDD0nAWKe6Yx1Q1oDgaguZ6FAFpyGHDJHgyYlVb+eMU1NND8qOEwkwBKPLqaow6MrIqdQcN96OSqu7cDKvItykXZP0KQYWYbS1N9sm+mARsmxxhI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5302.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?DFmMO77A4x1gmSpv6SryxSPqc8rawcBog/mBokAV8VPV1spVf1WqZ/cCgg/j?=
 =?us-ascii?Q?pcoAOgND+IEeYOx2qR8GETRXnQa38gO/adocevbYkDEMNtBhtpDHffRYg1/3?=
 =?us-ascii?Q?n4UUaMNeaYESsmFqpFVzvL1ee2Q/EKRbg7rrvNhvWVZLLjmpR8A1xOo51xS0?=
 =?us-ascii?Q?EhIKnAYLZz8pnIWHI3hkzBnYhnhmNEMGoe1khXIgb/Q+1PW7WXxB9RkJnMHq?=
 =?us-ascii?Q?KQlF/ELkbGRL5UtYlo/xTAiolpa/D27P4rjAgP+PoPXq9ViWmiFwQ1gXADX9?=
 =?us-ascii?Q?6l4A+9mXA6obg5qizG1zW7XUfZdyP2sXO6VXlr+fLrYnlaJYWy4OkiAESYzf?=
 =?us-ascii?Q?/lbIKHnMkcuFq6Qug1ejRAuYUFkGAOnV9duIrF2SgaOlmaeW4S3P3e4e1twI?=
 =?us-ascii?Q?rfLazTc11jWEuCo4aW1ck10dCBMi7cdwEfiSX7IQ7m5Q7hI0R7vTIG7JP4uJ?=
 =?us-ascii?Q?mByswZbixMjkKh1ZaZ6fPolmRyt2BGnBM5uRcFVva0l/5qixUu5sPO4M2wwi?=
 =?us-ascii?Q?6I2UBY8veYw8FQJfg1LkgkLbBfWrfnrWrtfHOidfAQAB7ghH/LJ1YooTEX54?=
 =?us-ascii?Q?FfZwfzKxNdWXHVr+y6+4Wr46ErJrCpNFndM/b4ZweSYysk0yj9h17TW8emhb?=
 =?us-ascii?Q?YBFZNmJYUf0tlRU6Eh4R/xp4posS+Kf81jhxHl3jg56GiU5PEIXanMC0g9RA?=
 =?us-ascii?Q?CY1vKOm+9ymYWSB4XJlicesoMMYMNPDgpUUqQyV21xHMpW2B8hoefGNnmfK7?=
 =?us-ascii?Q?6JJleisW8tUrjjObmg+jcdUcInLGylwrIaLVl6brWON0Zm2Tz0vCfCMwSLEb?=
 =?us-ascii?Q?3wTX7kf2epohKSzBQO9Y5k2AhHafsqi4h0O7QnEf30v7v2JRzXATH5V3Kp2Z?=
 =?us-ascii?Q?/kOKScIaWiJTsTZ8Iv+MREdVmFmcUW17VzLe6WsD42yD/V+ZzJtqEq0HhMZ4?=
 =?us-ascii?Q?sHTHde7JpsE0n2DO5HkylJ8bXMkSzRnu+R5DhFPKKpvAsTqI43qrA2AYEhy6?=
 =?us-ascii?Q?hz9ac8j1ZcVyZLviEbRLGY45ULqgEvhjojWmvqI1sKjIxHcvD+jARWKhSZBd?=
 =?us-ascii?Q?deZRZ8D9HUFG3sNESTeWFYQju3jsk4ovl5nCnSz2FyAhtpilwuZ+NgTs2FYJ?=
 =?us-ascii?Q?AjoSXQ4MsNEO2LH0cJ/pkc08gqW+4TK935EspZu44jeLG9j+6RjwjWkLUgoW?=
 =?us-ascii?Q?CdTc8tboumbvYGrs6fGN8pu9qiWlL2j8+STBpzJ8BHyI1bKLAMkuLUBX9fXf?=
 =?us-ascii?Q?4PlT/DinbLOKCpsfxD2PciDTDVM7jmhMFku6fdj842KFFK98M4L0jwvIwAmG?=
 =?us-ascii?Q?Poro0KNhfBy6rIlvClK1l0sNi3CGFMY2ypKuaS6ULdsE+iH4xDIk23Ks2x5s?=
 =?us-ascii?Q?OKQb+Pxotqdsxoxsh6eAffly5on4cORKD6NF53Tk7BTPqHWAL7lqcmSh5h50?=
 =?us-ascii?Q?lLGherUO7x8+slmEII9+7dPvig3vx0qgJ9LSNpmkqyj/l7W9wvyCQtLHuURM?=
 =?us-ascii?Q?MdsgtaRs0UM0KgqWHZsgjt54Ejcm1oUi7fZkuEwaTtUet9ejudX7m/pBeU1X?=
 =?us-ascii?Q?j0QK6V1jf4kPqkz056SM91XzGD5mHf7QEjFk7eA9bVxEMbkcPGVtDb9T+Rk7?=
 =?us-ascii?Q?+tvD9uDkO/P5QAB+scf06CQBKc8df2vFfp1Y0bxvvDEYJTrfKGjiUzdRgL/u?=
 =?us-ascii?Q?OqW/ks+hIb1mVvICF5DcXtJIoe8lj5ZL5l0RfQbD21xqEPqR?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5302.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2d28f38-30b4-4906-8269-08df5b698ca0
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 11:41:39.8371 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F5W/oj4wopNaApHSx1RkObJXn/o5jyFVWLQx5d6UJEN2L0ipVLIHwTe1BBNTIf2c
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7079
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Emily Deng <Emily.Deng@amd.com>

Emily Deng
Best Wishes

>-----Original Message-----
>From: Ziheng Wei <zihengw03@163.com>
>Sent: Wednesday, December 16, 2026 4:12 PM
>To: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
><Christian.Koenig@amd.com>; David Airlie <airlied@gmail.com>; Simona Vette=
r
><simona@ffwll.ch>
>Cc: Deng, Emily <Emily.Deng@amd.com>; amd-gfx@lists.freedesktop.org; dri-
>devel@lists.freedesktop.org; linux-kernel@vger.kernel.org; stable@vger.ker=
nel.org
>Subject: [PATCH v3 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll on
>disconnect
>
>Both xgpu_ai_mailbox_trans_msg() and xgpu_nv_mailbox_trans_msg() clear
>TRN_MSG_VALID and spin in an unbounded while (trn) loop until TRN_MSG_ACK
>deasserts. When the PCIe device is hot-unplugged, register reads return 0x=
ff so trn
>stays asserted, hanging teardown callers such as
>amdgpu_virt_request_full_gpu(adev, false) and any bad-page work synchronou=
sly
>canceled during device removal. xgpu_ai_mailbox_trans_msg() has no early e=
xit on
>disconnect or timeout at all, and
>xgpu_nv_mailbox_trans_msg() only exits on 0xFFFFFFFF in RCV_DW0 or
>IDH_RAS_ERROR_DETECTED, which fails if the PF leaves TRN_MSG_ACK
>asserted while the device is still responsive or if RCV_DW0 differs.
>
>Split the pre-send ACK-clear wait into
>xgpu_{ai,nv}_mailbox_wait_ack_clear() and the transmit/poll_ack() step int=
o
>xgpu_{ai,nv}_mailbox_send_msg() while keeping
>xgpu_{ai,nv}_mailbox_trans_msg() invoking both for .trans_msg and ready_to=
_reset().
>In wait_ack_clear(), exit immediately with -ENODEV when
>pci_dev_is_disconnected(adev->pdev) is true and bound the ACK-clear wait w=
ith
>AI/NV_MAILBOX_POLL_ACK_TIMEDOUT returning -ETIME (matching other mailbox
>timeouts and avoiding AMDGPU_RETRY_SRIOV_RESET() retries). Abort
>xgpu_{ai,nv}_send_access_requests*() early on -ENODEV or -ETIME from
>wait_ack_clear() while preserving the existing post-send poll_ack() "conti=
nue"
>fallback.
>
>Found by LLM-assisted static analysis.
>Compile-tested only on x86_64; not tested on real hardware.
>
>Fixes: 48527e5296ed ("drm/amdgpu: refactoring mailbox to fix TDR handshake
>bugs(v2)")
>Fixes: 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x")
>Cc: stable@vger.kernel.org
>Signed-off-by: Ziheng Wei <zihengw03@163.com>
>---
>v2 -> v3:
>- Return -ETIME instead of -ETIMEDOUT on TRN_MSG_ACK clear timeout,
>  matching all other mailbox timeouts and avoiding
>  AMDGPU_RETRY_SRIOV_RESET() retries (Emily Deng).
>- Split xgpu_{ai,nv}_mailbox_wait_ack_clear() and
>  xgpu_{ai,nv}_mailbox_send_msg() so xgpu_{ai,nv}_send_access_requests*()
>  aborts early on pre-send -ENODEV or -ETIME without altering the
>  existing post-send poll_ack() "continue" fallback (Emily Deng).
>
>v2: https://lore.kernel.org/r/20261215030755.276310-1-zihengw03@163.com
>v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
> drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c | 47 +++++++++++++++++++++++----
>drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 43 +++++++++++++++++++++---
> 2 files changed, 78 insertions(+), 12 deletions(-)
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>index e9e3bf792..fe36e1f52 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>@@ -126,27 +126,44 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *ad=
ev,
>enum idh_event event)
>       return -ETIME;
> }
>
>-static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
>-            enum idh_request req, u32 data1, u32 data2, u32 data3)
>+static int xgpu_ai_mailbox_wait_ack_clear(struct amdgpu_device *adev)
> {
>-      u32 reg;
>-      int r;
>+      unsigned long end =3D jiffies +
>+msecs_to_jiffies(AI_MAILBOX_POLL_ACK_TIMEDOUT);
>       uint8_t trn;
>
>       /* IMPORTANT:
>        * clear TRN_MSG_VALID valid to clear host's RCV_MSG_ACK
>        * and with host's RCV_MSG_ACK cleared hw automatically clear host'=
s
>RCV_MSG_ACK
>        * which lead to VF's TRN_MSG_ACK cleared, otherwise below
>xgpu_ai_poll_ack()
>-       * will return immediatly
>+       * will return immediately
>        */
>       do {
>+              if (pci_dev_is_disconnected(adev->pdev))
>+                      return -ENODEV;
>+
>               xgpu_ai_mailbox_set_valid(adev, false);
>               trn =3D xgpu_ai_peek_ack(adev);
>               if (trn) {
>+                      if (time_after(jiffies, end)) {
>+                              dev_err(adev->dev,
>+                                      "TRN_MSG_ACK did not clear in %d ms=
ec\n",
>+                                      AI_MAILBOX_POLL_ACK_TIMEDOUT);
>+                              return -ETIME;
>+                      }
>                       dev_err_ratelimited(adev->dev, "trn=3D%x ACK should=
 not assert!
>wait again !\n", trn);
>                       msleep(1);
>               }
>-      } while(trn);
>+      } while (trn);
>+
>+      return 0;
>+}
>+
>+static int xgpu_ai_mailbox_send_msg(struct amdgpu_device *adev,
>+                                  enum idh_request req, u32 data1,
>+                                  u32 data2, u32 data3)
>+{
>+      u32 reg;
>+      int r;
>
>       reg =3D RREG32_NO_KIQ(SOC15_REG_OFFSET(NBIO, 0,
>
>mmBIF_BX_PF0_MAILBOX_MSGBUF_TRN_DW0));
>@@ -173,12 +190,28 @@ static int xgpu_ai_mailbox_trans_msg (struct
>amdgpu_device *adev,
>       return r;
> }
>
>+static int xgpu_ai_mailbox_trans_msg(struct amdgpu_device *adev,
>+                                   enum idh_request req, u32 data1,
>+                                   u32 data2, u32 data3)
>+{
>+      int r =3D xgpu_ai_mailbox_wait_ack_clear(adev);
>+
>+      if (r)
>+              return r;
>+
>+      return xgpu_ai_mailbox_send_msg(adev, req, data1, data2, data3); }
>+
> static int xgpu_ai_send_access_requests(struct amdgpu_device *adev,
>                                       enum idh_request req)
> {
>       int r;
>
>-      xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
>+      r =3D xgpu_ai_mailbox_wait_ack_clear(adev);
>+      if (r =3D=3D -ENODEV || r =3D=3D -ETIME)
>+              return r;
>+
>+      xgpu_ai_mailbox_send_msg(adev, req, 0, 0, 0);
>
>       /* start to check msg if request is idh_req_gpu_init_access */
>       if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS ||
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>index f6e99b07c..cd0d71737 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>@@ -151,30 +151,47 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *ad=
ev,
>enum idh_event event)
>       return -ETIME;
> }
>
>-static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
>-            enum idh_request req, u32 data1, u32 data2, u32 data3)
>+static int xgpu_nv_mailbox_wait_ack_clear(struct amdgpu_device *adev)
> {
>-      int r;
>+      unsigned long end =3D jiffies +
>+msecs_to_jiffies(NV_MAILBOX_POLL_ACK_TIMEDOUT);
>       uint8_t trn;
>
>       /* IMPORTANT:
>        * clear TRN_MSG_VALID valid to clear host's RCV_MSG_ACK
>        * and with host's RCV_MSG_ACK cleared hw automatically clear host'=
s
>RCV_MSG_ACK
>        * which lead to VF's TRN_MSG_ACK cleared, otherwise below
>xgpu_nv_poll_ack()
>-       * will return immediatly
>+       * will return immediately
>        */
>       do {
>+              if (pci_dev_is_disconnected(adev->pdev))
>+                      return -ENODEV;
>+
>               if (xgpu_nv_rcvd_ras_intr(adev))
>                       return -EBUSY;
>
>               xgpu_nv_mailbox_set_valid(adev, false);
>               trn =3D xgpu_nv_peek_ack(adev);
>               if (trn) {
>+                      if (time_after(jiffies, end)) {
>+                              dev_err(adev->dev,
>+                                      "TRN_MSG_ACK did not clear in %d ms=
ec\n",
>+                                      NV_MAILBOX_POLL_ACK_TIMEDOUT);
>+                              return -ETIME;
>+                      }
>                       dev_err_ratelimited(adev->dev, "trn=3D%x ACK should=
 not assert!
>wait again !\n", trn);
>                       msleep(1);
>               }
>       } while (trn);
>
>+      return 0;
>+}
>+
>+static int xgpu_nv_mailbox_send_msg(struct amdgpu_device *adev,
>+                                  enum idh_request req, u32 data1,
>+                                  u32 data2, u32 data3)
>+{
>+      int r;
>+
>       dev_dbg(adev->dev, "trans_msg req =3D 0x%x, data1 =3D 0x%x\n", req,=
 data1);
>       WREG32_NO_KIQ(mmMAILBOX_MSGBUF_TRN_DW0, req);
>       WREG32_NO_KIQ(mmMAILBOX_MSGBUF_TRN_DW1, data1); @@ -192,6
>+209,18 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev=
,
>       return r;
> }
>
>+static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
>+                                   enum idh_request req, u32 data1,
>+                                   u32 data2, u32 data3)
>+{
>+      int r =3D xgpu_nv_mailbox_wait_ack_clear(adev);
>+
>+      if (r)
>+              return r;
>+
>+      return xgpu_nv_mailbox_send_msg(adev, req, data1, data2, data3); }
>+
> static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *=
adev,
>                       enum idh_request req, u32 data1, u32 data2, u32 dat=
a3)  { @@
>-207,7 +236,11 @@ static int xgpu_nv_send_access_requests_with_param(struc=
t
>amdgpu_device *adev,
>               goto out;
>       }
>
>-      r =3D xgpu_nv_mailbox_trans_msg(adev, req, data1, data2, data3);
>+      r =3D xgpu_nv_mailbox_wait_ack_clear(adev);
>+      if (r =3D=3D -ENODEV || r =3D=3D -ETIME)
>+              goto out;
>+      if (!r)
>+              r =3D xgpu_nv_mailbox_send_msg(adev, req, data1, data2, dat=
a3);
>       if (r =3D=3D -EBUSY) {
>               dev_warn(adev->dev, "Ras interrupt detected, dropping reque=
st
>0x%x\n", req);
>               goto out;
>
>base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
>--
>2.43.0

