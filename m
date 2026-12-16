Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925D7606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hNPfu0W3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20AF3112AFA;
	Wed, 16 Dec 2026 16:59:52 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012057.outbound.protection.outlook.com [52.101.48.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA002112B04
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 16:59:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sB009hmI2r7DniAeE1lzG48NSnuaMM/zF/7q7tUxxTlC5hhD3rxbKRhCoyVum1kZ9FvgJ6y/5I0TKQiEhBp7EUZgzstIxi1eDE7IZ/Q/H3WETXSjTw6zSi4My18qpUNacFgeMGYr1PUOwxn3R5lW0N8zx4yMhFXwjD1AIQyXmBBub2ehazovu7xhOT3/Ktt6v89aLX8vrBXpI7+Lzm6QmxFenawhiTPECXIvPNU0XYHhyqEZKp5PInDLf7VqTcDIsaIHy/UmB93RR0L9GoJItoLiOB1VR4qJVdQlid7dHQsEALC3CfF0Sb5fxSf9Y4JiNu2UFwQ/ZzUDdS22xv6alw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ETgBwU5PT7zsHE+j3x2N6NaQovwWQhRwKWDe8XpvtL0=;
 b=ij1vm+Kbe5Q0HOsR66u2FAFgiG9PD5X5fGGcQ1ww4sYgpg2t96v9YxLc6hv0WdURFUEcUAaXxTccVIzEA8lSOZNnLX4NoRJxHhpIs4eo8sBjv2HYVD0X+/KPfKxUjJ40b52Jjspq41Bxgn9DaR75voa2rP9E+YZAku5LvFLeq2BuMsctoNQLSd50xpjoCvOCKfnmVECG9oTSlw7eJUj2Zs254tGeXzoZlrvm+FeYkfJC/gpzHIPlBBBulOuuBJCyyMRRR1jMHWxdZLrIsJr7OSIe13V+0enuTaZy5EO3V6PCyWSVJGUJr3QnQRlYxrykvAeg+pB69mNvHEr1p7o+Xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ETgBwU5PT7zsHE+j3x2N6NaQovwWQhRwKWDe8XpvtL0=;
 b=hNPfu0W3HY1YxENav9nX9syLbh3Gvlurfn64iwxPayJ1iuU46r8TGotfWEU+hf4NW34lMmME3b1SbgUOCaPX58Z4wJG4A2JPfNODvo4WfY7iCxy9Ir2OM0tZB5y/31T+c55v32X9GHtsX/bxVf2xt1G/+HTNvQynUnPXpPhvBpM=
Received: from BL1SPRMB0008.namprd12.prod.outlook.com (2603:10b6:208:39e::17)
 by MW6PR12MB8835.namprd12.prod.outlook.com (2603:10b6:303:240::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 16:59:40 +0000
Received: from BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f]) by BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 16:59:38 +0000
From: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>
To: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, =?iso-8859-1?Q?Timur_Krist=F3f?=
 <timur.kristof@gmail.com>, "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>,
 "Koenig, Christian" <Christian.Koenig@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v5] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Thread-Topic: [PATCH v5] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Thread-Index: AQHdjX6A6i0O7ajDSE659mReHo7AtLdf4hpA
Date: Wed, 16 Dec 2026 16:59:38 +0000
Message-ID: <BL1SPRMB0008380BFA69DBD04B6B655CED5E2@BL1SPRMB0008.namprd12.prod.outlook.com>
References: <20261215213404.26293-1-Dusica.Milinkovic@amd.com>
 <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
In-Reply-To: <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: timur.kristof@gmail.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-16T16:57:33.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1SPRMB0008:EE_|MW6PR12MB8835:EE_
x-ms-office365-filtering-correlation-id: 446ed17d-1d86-4124-ed08-08df5b95f848
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|921020|38070700021|10067099003|261009221727099003|261009223027099003|261021123027099003|261009223327099003|261009221227099003|261009220027099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: DYceRQUmYOjulAH57MK9C+kB6VIlpfVtT16ZzFXKm8noEHECMZTZiZhcW++QFJgVXj1TkP+UOtCIYDEQwZ6H45FbKT6XTFGZFDYjVJjJSw5OOX5mWLN3LNukRtXLBv+wxR1Kq1jBCD7uw7d2vykf+gD6Jgu4KYJRKdpGPaQ/zDjrCN0lUN22LS1zykyJsEYS+Vo3hgkBPvp3Bp4Zk++/tC9QP8I3Y5MNOKOdeXlILfZoOFy0bRFJjVPgjwv39HkzJCdtuFjVH7Nx7rv8aeZlhuoI7qR2q7wJpfvQ7crJBalZ9p69v2Y0IMF7BGkxkvepxXNQYr1FGV+MtiSTv8IpmC5yAXYRAwYoZv9ahOTwmOEveQGVR/kLl2e0zowZmJm914Q9gXnZLzxw/MfBXj0uPhQvu7jiHg0VNaZBn0806pEFOtxjw1/ZabMA0A/D3ySwLSXi99UMpQ+EN7kyvIUAjAgOZE1X7rWpO0PGMkxNbjtm0jIh7dKglcYXOludsN/oLzy6hLCnO6iT7TjKb/+kCBVKffkbztOtkZAPMhOmon2m1v78O9SORJkouZ2UAeCURO4SA/C3iXLPdawLNIBdNfgilj3AVP6jU5BDgQ41V2G3bzVU1MOXO7rjPPAChT9lMRvexMe+RxLUzoYyeIjxCri/YXSt2pb/xnCjGisWThh1PT/GFrXHAnsn0qj4Q211TsQ+t8JcEar6fa0X48jIE26MnlD0+X3t8tYhQX5X0FQeKtfxHOgs4kr+05tySqC3
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1SPRMB0008.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261009221727099003)(261009223027099003)(261021123027099003)(261009223327099003)(261009221227099003)(261009220027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?tiUFRSPBedD98ZToTz1w5zYhdZguVSwPJDxaX5/nsbQOid35zB8wBS+xXh?=
 =?iso-8859-1?Q?n+IelKys3kMQYe9s1XsugBgAiCNouMlH3n8JUyCZ1hBcb5XpcDmDcjK7m3?=
 =?iso-8859-1?Q?chToDiCJkOPKDQ01+qOuRtvlcYFgDz7AUDwTO1o1MgRJZUXgFuI5us0m+L?=
 =?iso-8859-1?Q?/WD52mN6Gb3CNN6hYDRWV+fXd7CDGTzCO5cBuuzzsKdDJpkZn5LfFQ+2EH?=
 =?iso-8859-1?Q?Lxyb+Oo3yb/5N3Ci/+X1VQ4RFqjRkQUIzDfoEkA7biCDdq0S6jrqQucO6u?=
 =?iso-8859-1?Q?us8B67BeF79z8ew1c5gZMmWhGS4IDN/jnFha0Ki0/kGY+926Q8Yet5pVDl?=
 =?iso-8859-1?Q?VcFqoOWqD2NKZoCkxVxDohGFbx1nr5Dn1wj9OymFqB3rYE1+wTUVB3Rvno?=
 =?iso-8859-1?Q?GzOa6Q6vnKpVWn5hbU4CE0BN5Q/XoBxZp39smE8e0CeVzAPXVxnd9uvzLN?=
 =?iso-8859-1?Q?NZCGJcDkt5SiEQOYJ5j5pO8gfQE8uFMH41XYbkuW5csjnZ4ZDfU/320SYI?=
 =?iso-8859-1?Q?0IE3lk+hnFlPOs4FW9mnMLEgoQQoX+aGZTGvKJJorLzAdWvIIZcaDMPZCe?=
 =?iso-8859-1?Q?BA1wDNrgmYdXUZ7P3qmaRtV/gmN6S1WSKKtYb0EExXU5VfCZTbbFYWwN6F?=
 =?iso-8859-1?Q?ZXs3mrOpA6Vx5b2P/MjKrlCmOH/tzkslvCaQP5Potl4ZG8wPT09lMd42Yx?=
 =?iso-8859-1?Q?3eWInxUDFw5Q7jNMwz6xh8544+aMVpAHoPrxyeWmf7f7kCU6Z6nJv/XpUg?=
 =?iso-8859-1?Q?bSjTmNGH0a3/ZTVbxaKkcp4O6CrX95tkNkL0dX4PHXHJHIzM3IJxZY53aR?=
 =?iso-8859-1?Q?7ho0X955E4ceVCrf966izAtX92Uf2ZO1dX/+yFHGFGOMlRZFHnYNsrKCr4?=
 =?iso-8859-1?Q?yWu3UHVk9w97b1FyvZIF6GAex5sfO1Fqiq8avniLhQ/7tNSYftNhphDr2D?=
 =?iso-8859-1?Q?zSOqRzev1RdVA4swKdck4wFh6Ma0VDe066NS7JfoNOXCpiw2QjDDUQKYtG?=
 =?iso-8859-1?Q?mnP+uH4Bh7UJc2SWMhRZR4dhLzzbzadz9xubzHU7lGA0CwxWhmMBd5GEh5?=
 =?iso-8859-1?Q?6peo8/3ZL6lVl1rYlb/uv+A6EX+lk7uDHKimxxCyqYPRLjSTPFOFKgks8G?=
 =?iso-8859-1?Q?fH5t9zLKIR/QCSdgFmnPo/CrnSzeuULZha/lXoJO+J+XjtP/PR998/OV9L?=
 =?iso-8859-1?Q?74emhuvchcCn5Xwd55+yLDNFJmdN+xUiLo9pAaPiAOmFQkYvpQ4V5YAUNF?=
 =?iso-8859-1?Q?IEQahiJJ8OtJCJHb32ZWKLxpJtLfKD+q9c9v7zYTPLinEGPJfrBal5F/hu?=
 =?iso-8859-1?Q?Fyz2lpxrwu2MH4qBuqWAaTFSGAykHoW8j+VwoCNJmeG2jEQwU+pJWXcCfT?=
 =?iso-8859-1?Q?TZAg2rIH/u968FS62A/Yto8IKpLVQ/gYyWXTtRBBJkc3MIEcQKkUnJjIjH?=
 =?iso-8859-1?Q?4cf+p7IxGpBa2o5SXD6op85ufNB1Wc6VOay5ZsWLk6jzysvQtX+j7gE7D5?=
 =?iso-8859-1?Q?wVPZSLyAqBPC3Sk4FbquUnh3AgnDKl1DgAnPtaNn1xzATEyzcYjyLs0e4U?=
 =?iso-8859-1?Q?dgH8hp39MNX7vqeELl/J2Ddy5O7Dj8czi/SKZMjE0v/Lhqc8k2X5KZEXla?=
 =?iso-8859-1?Q?hu8jBDzcPPGYtFOoj7P+4xoVGMP852Torw+sbh/Y56lv+F5jDWT5TY6lkM?=
 =?iso-8859-1?Q?ix69gUfPKJlUOKDD+xdD7A3zIKNYPkQ4p1cAFuxDWZykQOB9p1eUGLlvba?=
 =?iso-8859-1?Q?CmYGFZKjfTifagejCIsUs4VUczmYSLoPZzZJEO1iIHNirP?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1SPRMB0008.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 446ed17d-1d86-4124-ed08-08df5b95f848
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 16:59:38.3435 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YC1q9mE0yDPIDKl42gOEvutaVjvR1uy5/3YPYwJBHrWn/nBR+x9cBmmrx3g1nvf5yi8QsyjSd6swww2nB+TgBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8835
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Hi @Timur Krist=F3f,
Could you please help review patch? And, Christian mentioned that you might=
 be able to test this on older ASICs, so if that's possible, I'd really app=
reciate your help

Thanks,
Dusica

-----Original Message-----
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
Sent: Wednesday, December 16, 2026 5:56 PM
To: Deucher, Alexander <Alexander.Deucher@amd.com>; Timur Krist=F3f <timur.=
kristof@gmail.com>; Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>; Koenig, Christ=
ian <Christian.Koenig@amd.com>; Lazar, Lijo <Lijo.Lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org; Milinkovic, Dusica <Dusica.Milinkovic@am=
d.com>
Subject: [PATCH v5] drm/amdgpu: force complete HW fences only after the eng=
ines are stopped

[why]
amdgpu_device_pre_asic_reset() force completes all HW fences while the engi=
nes which were not hung are still running. Their memory can then be freed w=
hile still in use, and they can write an older seq over the force completed=
 one, so the IB test after the reset times out. Seen on SR-IOV when a compu=
te ring hangs while gfx is busy.

[how]
Force complete the fences in amdgpu_device_force_complete_fences() once the=
 engines are stopped: after the reset handler's perform_reset, after the ba=
re metal ASIC reset, after the SR-IOV FLR, and on a failed reset to release=
 the waiters. Mode2 doesn't reset VCN/JPEG, those are completed as before. =
The rings are selected by fence_drv.initialized, which also covers KIQ and =
MES.

The UVD fence is in VRAM, which isn't accessible after a full reset until t=
he ASIC is posted again. Signal those fences in software only with amdgpu_f=
ence_driver_force_completion_sw(), and keep the fallback timer from reading=
 the fence memory during a reset.

amdgpu_dpm_compute_clocks() stops waiting for the ring fences and leaves th=
e clocks alone once a reset starts, so it can't block the reset.

v2: force complete after the ASIC reset, not after the suspend
v3: handle the UVD fence in VRAM and the amdgpu_dpm_compute_clocks() wait
v4: signal the UVD fences in software, stop the DPM wait on a reset
v5: fix the DPM wait, UVD fallback timer and fence processing races

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
Testing:
- Bare metal (v5): mode2 reset through amdgpu_gpu_recover while a gfx
  workload runs. Without the patch the IB test after the reset fails.
- SR-IOV (v2, same path in v5): compute hang while a gfx workload runs.
  Without the patch the IB test after the FLR fails.
- UVD and legacy DPM are not tested. Timur, could you give it a try on
  an older generation?

Sashiko points from v4 fixed in v5:
- DPM wait livelock: wait for one fixed fence instead of the latest one.
- DPM clock update during a reset: skipped when a reset started meanwhile.
- UVD fallback timer during the reset: it doesn't read the fence memory.
- Fallback timer re-arm and concurrent fence processing in the software
  completion: delete the timer again, take the fence out with xchg().

Sashiko points not changed in the code:
- XGMI: if a hive node fails the reset, the other nodes may still be
  resetting when their fences are signaled. Before this patch they were
  signaled even earlier, and flushing all reset works can hang with BACO.
- UVD on SR-IOV: the fence memory is still written after the FLR, VRAM
  of a VF should be accessible then (not verified, Vega10 only).
- Mode2 and VCN/JPEG: the mode2 handlers only reset GFX, SDMA and MES,
  VCN/JPEG keep running and their fences are force completed as before
  this patch. A hung VCN/JPEG ring normally goes through the per queue
  reset. Intentionally not changed here.
- UVD saved_bo: a reset during suspend restores the old fence value, as
  it did before this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 115 ++++++++++--------  drive=
rs/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 128 +++++++++++++++------  drivers/=
gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   3 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  24 +++-
 6 files changed, 199 insertions(+), 85 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdg=
pu/amdgpu.h
index 455505cf7762..90cfe3e82f84 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1044,6 +1044,10 @@ void amdgpu_device_set_sriov_virtual_display(struct =
amdgpu_device *adev);  int amdgpu_device_pre_asic_reset(struct amdgpu_devic=
e *adev,
                                 struct amdgpu_reset_context *reset_context=
);

+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+                                        struct amdgpu_reset_context *reset=
_context,
+                                        bool vram_accessible);
+
 int amdgpu_do_asic_reset(struct list_head *device_list_handle,
                         struct amdgpu_reset_context *reset_context);

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_device.c
index 20245502ccfa..a6c40249dd59 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4971,6 +4971,50 @@ int amdgpu_device_resume(struct drm_device *dev, boo=
l notify_clients)
        return 0;
 }

+/**
+ * amdgpu_device_force_complete_fences - force complete all HW fences
+for a reset
+ *
+ * @adev: amdgpu_device pointer
+ * @reset_context: amdgpu reset context pointer
+ * @vram_accessible: whether the fence memory in VRAM (UVD) can be
+accessed
+ *
+ * Called once the engines are stopped, otherwise their memory can be
+freed
+ * while in use and they can overwrite the force completed seq. A
+failed
+ * reset still calls it to release the waiters.
+ *
+ * The rings are selected by fence driver, since stopping the engines
+clears
+ * sched.ready of some of them (KIQ, MES, VPE).
+ *
+ * When VRAM may not be accessible (full or failed reset), the fences
+in VRAM
+ * (UVD) are only signaled in software.
+ */
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+                                        struct amdgpu_reset_context *reset=
_context,
+                                        bool vram_accessible)
+{
+       struct dma_fence *fence =3D NULL;
+       int i;
+
+       if (reset_context->reset_req_dev =3D=3D adev && reset_context->job)
+               fence =3D &reset_context->job->hw_fence->base;
+
+       amdgpu_fence_driver_isr_toggle(adev, true);
+
+       for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
+               struct amdgpu_ring *ring =3D adev->rings[i];
+
+               if (!ring || !ring->fence_drv.initialized)
+                       continue;
+
+               if (!vram_accessible && ring->funcs->type =3D=3D AMDGPU_RIN=
G_TYPE_UVD)
+                       amdgpu_fence_driver_force_completion_sw(ring, fence=
);
+               else
+                       amdgpu_fence_driver_force_completion(ring, fence);
+       }
+
+       amdgpu_fence_driver_isr_toggle(adev, false); }
+
 /**
  * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
  *
@@ -4998,6 +5042,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_de=
vice *adev,
        if (r)
                return r;

+       /* the VF engines only stop with the FLR done by the host */
+       amdgpu_device_force_complete_fences(adev, reset_context, true);
+
        amdgpu_ras_clear_err_state(adev);
        amdgpu_irq_gpu_reset_resume_helper(adev);

@@ -5254,62 +5301,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *=
adev)  int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
                                 struct amdgpu_reset_context *reset_context=
)  {
-       struct amdgpu_job *job =3D NULL;
-       struct dma_fence *fence =3D NULL;
        struct amdgpu_device *tmp_adev =3D reset_context->reset_req_dev;
        bool need_full_reset =3D
                test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
        int i, r;

-       if (reset_context->reset_req_dev =3D=3D adev)
-               job =3D reset_context->job;
-
        if (amdgpu_sriov_vf(adev))
                amdgpu_virt_pre_reset(adev);

-       amdgpu_fence_driver_isr_toggle(adev, true);
-
-       if (job)
-               fence =3D &job->hw_fence->base;
-
-       /* block all schedulers and reset given job's ring */
-       for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
-               struct amdgpu_ring *ring =3D adev->rings[i];
-
-               if (!amdgpu_ring_sched_ready(ring))
-                       continue;
-
-               /* after all hw jobs are reset, hw fence is meaningless, so=
 force_completion */
-               amdgpu_fence_driver_force_completion(ring, fence);
-       }
-
-       /*
-        * MES scheduler rings have no drm scheduler, so they are missed by=
 the
-        * loop above. Realign their polling fence too (one per XCC), other=
wise the
-        * first post-reset submission polls forever on a stale seq. sched.=
ready is
-        * only set while the driver owns the ring.
-        */
-       for (i =3D 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
-               struct amdgpu_ring *mes_ring =3D &adev->mes.ring[i];
-
-               if (mes_ring->fence_drv.initialized && mes_ring->sched.read=
y)
-                       amdgpu_fence_driver_force_completion(mes_ring, fenc=
e);
-       }
-
-       /*
-        * KIQ rings are polling-fence/no_scheduler like MES, so realign th=
eir
-        * fence too (one ring per XCC), otherwise the first post-reset KIQ
-        * submission polls forever on a stale seq.
-        */
-       for (i =3D 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
-               struct amdgpu_ring *kiq_ring =3D &adev->gfx.kiq[i].ring;
-
-               if (kiq_ring->fence_drv.initialized && kiq_ring->sched.read=
y)
-                       amdgpu_fence_driver_force_completion(kiq_ring, fenc=
e);
-       }
-
-       amdgpu_fence_driver_isr_toggle(adev, false);
-
        r =3D amdgpu_reset_prepare_hwcontext(adev, reset_context);
        /* If reset handler not implemented, continue; otherwise return */
        if (r =3D=3D -EOPNOTSUPP)
@@ -5547,6 +5546,10 @@ int amdgpu_do_asic_reset(struct list_head *device_li=
st_handle,
                }
        }

+       list_for_each_entry(tmp_adev, device_list_handle, reset_list)
+               amdgpu_device_force_complete_fences(tmp_adev, reset_context=
,
+                                                   !need_full_reset);
+
        if (!r && amdgpu_ras_intr_triggered()) {
                list_for_each_entry(tmp_adev, device_list_handle, reset_lis=
t) {
                        amdgpu_ras_reset_error_count(tmp_adev,
@@ -5820,8 +5823,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_de=
vice *adev,
        if (amdgpu_sriov_vf(adev)) {

                /* Bail out of reset early */
-               if (amdgpu_ras_is_rma(adev))
+               if (amdgpu_ras_is_rma(adev)) {
+                       amdgpu_device_force_complete_fences(adev, reset_con=
text, false);
                        return -ENODEV;
+               }

                if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras=
_interrupt(adev)) {
                        dev_dbg(adev->dev, "Detected RAS error, wait for FL=
R completion\n"); @@ -5834,12 +5839,22 @@ static int amdgpu_device_asic_res=
et(struct amdgpu_device *adev,
                        amdgpu_virt_release_full_gpu(adev, true);
                        goto retry;
                }
-               if (r)
+               if (r) {
+                       /* the FLR may have never happened, still release t=
he waiters */
+                       amdgpu_device_force_complete_fences(adev, reset_con=
text, false);
                        adev->asic_reset_res =3D r;
+               }
        } else {
                r =3D amdgpu_do_asic_reset(device_list, reset_context);
                if (r && r =3D=3D -EAGAIN)
                        goto retry;
+               if (r) {
+                       /* the ASIC may have never been reset, still releas=
e the waiters */
+                       list_for_each_entry(tmp_adev, device_list, reset_li=
st)
+                               amdgpu_device_force_complete_fences(tmp_ade=
v,
+                                                                   reset_c=
ontext,
+                                                                   false);
+               }
        }

        list_for_each_entry(tmp_adev, device_list, reset_list) { diff --git=
 a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/a=
mdgpu_fence.c
index 83bd18f3bfac..8350882ef9af 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -193,18 +193,11 @@ static void amdgpu_fence_schedule_fallback(struct amd=
gpu_ring *ring)
                  jiffies + AMDGPU_FENCE_JIFFIES_TIMEOUT);  }

-/**
- * amdgpu_fence_process - check for fence activity
- *
- * @ring: pointer to struct amdgpu_ring
- *
- * Checks the current fence value and calculates the last
- * signalled fence value. Wakes the fence queue if the
- * sequence number has increased.
- *
- * Returns true if fence was processed
+/*
+ * Signal the fences up to the value in the fence memory, or up to the
+last
+ * emitted fence when the fence memory can't be accessed.
  */
-bool amdgpu_fence_process(struct amdgpu_ring *ring)
+static bool amdgpu_fence_process_seq(struct amdgpu_ring *ring, bool
+read_mem)
 {
        struct amdgpu_fence_driver *drv =3D &ring->fence_drv;
        struct amdgpu_device *adev =3D ring->adev; @@ -212,7 +205,7 @@ bool=
 amdgpu_fence_process(struct amdgpu_ring *ring)

        do {
                last_seq =3D atomic_read(&ring->fence_drv.last_seq);
-               seq =3D amdgpu_fence_read(ring);
+               seq =3D read_mem ? amdgpu_fence_read(ring) : drv->sync_seq;

        } while (atomic_cmpxchg(&drv->last_seq, last_seq, seq) !=3D last_se=
q);

@@ -233,9 +226,12 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
                last_seq &=3D drv->num_fences_mask;
                ptr =3D &drv->fences[last_seq];

-               /* There is always exactly one thread signaling this fence =
slot */
-               fence =3D rcu_dereference_protected(*ptr, 1);
-               RCU_INIT_POINTER(*ptr, NULL);
+               /*
+                * amdgpu_fence_driver_force_completion_sw() doesn't update=
 the
+                * fence memory, so a concurrent caller reading it can move
+                * last_seq back and walk the same slots.
+                */
+               fence =3D xchg(ptr, NULL);

                if (!fence)
                        continue;
@@ -248,6 +244,22 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
        return true;
 }

+/**
+ * amdgpu_fence_process - check for fence activity
+ *
+ * @ring: pointer to struct amdgpu_ring
+ *
+ * Checks the current fence value and calculates the last
+ * signalled fence value. Wakes the fence queue if the
+ * sequence number has increased.
+ *
+ * Returns true if fence was processed
+ */
+bool amdgpu_fence_process(struct amdgpu_ring *ring) {
+       return amdgpu_fence_process_seq(ring, true); }
+
 /**
  * amdgpu_fence_fallback - fallback for hardware interrupts
  *
@@ -260,6 +272,11 @@ static void amdgpu_fence_fallback(struct timer_list *t=
)
        struct amdgpu_ring *ring =3D timer_container_of(ring, t,
                                                      fence_drv.fallback_ti=
mer);

+       /* the UVD fence is in VRAM, which may not be accessible during a r=
eset */
+       if (ring->funcs->type =3D=3D AMDGPU_RING_TYPE_UVD &&
+           amdgpu_in_reset(ring->adev))
+               return;
+
        if (amdgpu_fence_process(ring))
                dev_warn(ring->adev->dev,
                         "Fence fallback timer expired on ring %s\n", @@ -2=
75,26 +292,42 @@ static void amdgpu_fence_fallback(struct timer_list *t)
  * Returns 0 if the fences have passed, error for all other cases.
  */
 int amdgpu_fence_wait_empty(struct amdgpu_ring *ring)
+{
+       struct dma_fence *fence =3D amdgpu_fence_get_last(ring);
+       int r;
+
+       if (!fence)
+               return 0;
+
+       r =3D dma_fence_wait(fence, false);
+       dma_fence_put(fence);
+       return r;
+}
+
+/**
+ * amdgpu_fence_get_last - get the last emitted fence of a ring
+ *
+ * @ring: ring index the fence is associated with
+ *
+ * Returns a reference to the last emitted fence, or NULL if there is
+none
+ * left to wait for.
+ */
+struct dma_fence *amdgpu_fence_get_last(struct amdgpu_ring *ring)
 {
        uint64_t seq =3D READ_ONCE(ring->fence_drv.sync_seq);
        struct dma_fence *fence, **ptr;
-       int r;

        if (!seq)
-               return 0;
+               return NULL;

        ptr =3D &ring->fence_drv.fences[seq & ring->fence_drv.num_fences_ma=
sk];
        rcu_read_lock();
        fence =3D rcu_dereference(*ptr);
-       if (!fence || !dma_fence_get_rcu(fence)) {
-               rcu_read_unlock();
-               return 0;
-       }
+       if (fence && !dma_fence_get_rcu(fence))
+               fence =3D NULL;
        rcu_read_unlock();

-       r =3D dma_fence_wait(fence, false);
-       dma_fence_put(fence);
-       return r;
+       return fence;
 }

 /**
@@ -671,15 +704,8 @@ void amdgpu_fence_driver_set_error(struct amdgpu_ring =
*ring, int error)
        spin_unlock_irqrestore(&drv->lock, flags);  }

-/**
- * amdgpu_fence_driver_force_completion - force signal latest fence of rin=
g
- *
- * @ring: fence of the ring to signal
- * @timedout_fence: fence of the timedout job
- *
- */
-void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
-                                         struct dma_fence *timedout_fence)
+static void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
+                                                struct dma_fence *timedout=
_fence)
 {
        struct amdgpu_fence_driver *drv =3D &ring->fence_drv;
        unsigned long flags;
@@ -698,11 +724,47 @@ void amdgpu_fence_driver_force_completion(struct amdg=
pu_ring *ring,
                }
        }
        spin_unlock_irqrestore(&drv->lock, flags);
+}

+/**
+ * amdgpu_fence_driver_force_completion - force signal latest fence of
+ring
+ *
+ * @ring: fence of the ring to signal
+ * @timedout_fence: fence of the timedout job
+ *
+ */
+void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
+                                         struct dma_fence *timedout_fence)=
 {
+       amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
        amdgpu_fence_write(ring, ring->fence_drv.sync_seq);
        amdgpu_fence_process(ring);
 }

+/**
+ * amdgpu_fence_driver_force_completion_sw - force signal all fences of
+ring
+ * without accessing the fence memory
+ *
+ * @ring: fence of the ring to signal
+ * @timedout_fence: fence of the timedout job
+ *
+ * For when the fence memory can't be accessed, e.g. the UVD fence in
+VRAM
+ * after a full ASIC reset. The fence memory must be written again
+before the
+ * ring is used.
+ */
+void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
+                                            struct dma_fence *timedout_fen=
ce) {
+       /* the fallback timer reads the fence memory */
+       timer_delete_sync(&ring->fence_drv.fallback_timer);
+
+       amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
+       amdgpu_fence_process_seq(ring, false);
+
+       /* a waiter can have armed it again before its fence was signaled *=
/
+       timer_delete_sync(&ring->fence_drv.fallback_timer);
+}
+
 /*
  * Kernel queue reset handling
  *
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_reset.c
index 8b8cd8f905e1..890c59f38f03 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *ad=
ev,  {
        int ret;
        struct amdgpu_reset_handler *reset_handler =3D NULL;
+       struct amdgpu_device *tmp_adev;

        if (adev->reset_cntl)
                reset_handler =3D adev->reset_cntl->get_reset_handler(
@@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *a=
dev,
        if (ret)
                return ret;

+       /* prepare_hwcontext doesn't stop all engines, only the reset does =
*/
+       if (reset_context->method !=3D AMD_RESET_METHOD_ON_INIT &&
+           reset_context->reset_device_list) {
+               list_for_each_entry(tmp_adev, reset_context->reset_device_l=
ist,
+                                   reset_list)
+                       amdgpu_device_force_complete_fences(tmp_adev, reset=
_context,
+                                                           true);
+       }
+
        return reset_handler->restore_hwcontext(adev->reset_cntl,
                                                reset_context);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_ring.h
index 107f4a1e64b2..4a952368d968 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -159,6 +159,8 @@ extern const struct drm_sched_backend_ops amdgpu_sched_=
ops;  void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int erro=
r);  void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
                                          struct dma_fence *timedout_fence)=
;
+void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
+                                            struct dma_fence *timedout_fen=
ce);
 void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
                                             struct amdgpu_fence *guilty_fe=
nce);

@@ -176,6 +178,7 @@ int amdgpu_fence_emit_polling(struct amdgpu_ring *ring,=
 uint32_t *s,
                              uint32_t timeout);
 bool amdgpu_fence_process(struct amdgpu_ring *ring);  int amdgpu_fence_wai=
t_empty(struct amdgpu_ring *ring);
+struct dma_fence *amdgpu_fence_get_last(struct amdgpu_ring *ring);
 signed long amdgpu_fence_wait_polling(struct amdgpu_ring *ring,
                                      uint32_t wait_seq,
                                      signed long timeout);
diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/a=
mdgpu_dpm.c
index 50ab2b690e7d..18fef7adf036 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
@@ -578,6 +578,7 @@ int amdgpu_dpm_set_apu_thermal_limit(struct amdgpu_devi=
ce *adev, uint32_t limit)  void amdgpu_dpm_compute_clocks(struct amdgpu_dev=
ice *adev)  {
        const struct amd_pm_funcs *pp_funcs =3D adev->powerplay.pp_funcs;
+       bool in_reset =3D amdgpu_in_reset(adev);
        int i;

        if (!adev->pm.dpm_enabled)
@@ -591,10 +592,29 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *=
adev)

        for (i =3D 0; i < AMDGPU_MAX_RINGS; i++) {
                struct amdgpu_ring *ring =3D adev->rings[i];
-               if (ring && ring->sched.ready)
-                       amdgpu_fence_wait_empty(ring);
+               struct dma_fence *fence;
+
+               if (!ring || !ring->sched.ready)
+                       continue;
+
+               fence =3D amdgpu_fence_get_last(ring);
+               if (!fence)
+                       continue;
+
+               /*
+                * Don't block a reset, the fences of a hung ring are only =
force
+                * completed after the ASIC reset.
+                */
+               while (!amdgpu_in_reset(adev) &&
+                      !dma_fence_wait_timeout(fence, false, msecs_to_jiffi=
es(10)))
+                       ;
+               dma_fence_put(fence);
        }

+       /* don't touch the HW while a reset which started meanwhile runs */
+       if (!in_reset && amdgpu_in_reset(adev))
+               return;
+
        mutex_lock(&adev->pm.mutex);
        pp_funcs->pm_compute_clocks(adev->powerplay.pp_handle);
        mutex_unlock(&adev->pm.mutex);
--
2.53.0

