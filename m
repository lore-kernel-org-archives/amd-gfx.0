Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5ABD606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jf/wT8Mv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 524A710E479;
	Mon, 28 Dec 2026 08:54:42 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011061.outbound.protection.outlook.com
 [40.93.194.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8E2110E479
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 08:54:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s1QDMo4F2WTcc/w1j+d7K/DxwAS7fpoNu7elI4UVcrbujc3WRzP6o/y8qWjkb0VCYtlto7hHlRovF21uTTRjfuuvWabSL+FLI24BIBJC2zBSvR1Nhlk5sMULCxNXa2c6+a6PgMMXfz7D/Mt09FNt3L6PB03FtAzVg15m5Uyxe8aZct5aGk6QBopbxBpIlDlEavXR7QXLIoh+8gf2iDTZAxOsuEZCt96NwCqBSlX4w7oW+9wdvtw6XuPyT4u0C8J6gDD6M1GyS5fV6pcECbDZ1RiXRQo4JaqyehHDJ3cMF7E7ESD3GThzfPHDwOHjkmnPhazexlmOk4zFJkhlr1thMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=45LOn5WTl71R+xNk8Zciz9K/hDaFbHoMgNbHB3GTWJI=;
 b=PjrYiyMvp6qg6B11Y9BG8V0g068gLorVU+lWaJelGSyoTLdj+ek5+jqBmdRF9aFzNBajbXBnH99KL/nfdobkoOwBrTPSNXixmg4AeGAuGZehrm3hwRnX3uSRIOzImwGP4gSHE35J+uR+nsfKFP1Vk2/9umnHH3QToI28tYaRaMB1RagmDp1uw2divaKxvD4kiDdWdOffn7xaEQFdWHRWCD8pM+aJcOAmq6SpRBHLPYayHNSuniaS8zE8M7xItNQoBdRYOoA6o4NPd2FwMLHBrS1d2Oi+hTgWFIpWqVdTpW7y5qaUUyDK2Xjaz979iH4GpZ/OZC8MEmeEKFoVtjuUQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=45LOn5WTl71R+xNk8Zciz9K/hDaFbHoMgNbHB3GTWJI=;
 b=Jf/wT8MvFBvBXJWaWuNvNumWR0mb8PmOD8hw7ueVTWKS4YZKnpU2fK6HdQ7W/rXY/wn2WDDXKtuPn+z0C4Pj4RXByBuPiar/7dZfDiQ7gehHMU5HAHWpnX9M1VLjV5gzTKTPhiOnmHFB2RwtUOqL8P7hGcM768N0tUYAyE4BX1s=
Received: from BL1SPRMB0008.namprd12.prod.outlook.com (2603:10b6:208:39e::17)
 by CH2PR12MB4088.namprd12.prod.outlook.com (2603:10b6:610:a5::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 08:54:32 +0000
Received: from BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f]) by BL1SPRMB0008.namprd12.prod.outlook.com
 ([fe80::1c4c:93d8:45a5:415f%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 08:54:32 +0000
From: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>
To: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Lazar, Lijo" <Lijo.Lazar@amd.com>, =?iso-8859-1?Q?Timur_Krist=F3f?=
 <timur.kristof@gmail.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after
 the engines are stopped
Thread-Topic: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after
 the engines are stopped
Thread-Index: AQHdkiDb9ZEDTEZ5Wk+mguNRXXtpkLdyHkcAgAAISNA=
Date: Mon, 28 Dec 2026 08:54:32 +0000
Message-ID: <BL1SPRMB0008C77F0EA401BA608F53FFED22A@BL1SPRMB0008.namprd12.prod.outlook.com>
References: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-3-Dusica.Milinkovic@amd.com>
 <DM4PR12MB51529F441EE502033E8BF5E7E322A@DM4PR12MB5152.namprd12.prod.outlook.com>
In-Reply-To: <DM4PR12MB51529F441EE502033E8BF5E7E322A@DM4PR12MB5152.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-28T07:56:28.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1SPRMB0008:EE_|CH2PR12MB4088:EE_
x-ms-office365-filtering-correlation-id: 5177c5e5-06f8-4ae1-5214-08df64c030ca
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|56012099006|4143699003|261009223027099003|261009221227099003|6133799003|38070700021|18002099003|22082099003|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: BIVwz1PIGSaXdvuP6KJh7Yih/F/QiWphvrhOM8vL1am0Iv+iBo/faPb0n8AY4+TG2YJgrIvp9W2LkJgc1brCh0teDA9PuvwxnIx1eEdNHkx8JrzGwJAG1b8iAWA3Voi19nHMxCMV3USuflPQq5LuoVzPLI8DrRX2HUreW1QiMwU/6dZjZ3H4hJS+8tYx4o/GpIAJjqNpyNEvBErKbEkOBOYv1J5GyYgYuPvNGU/kBtkfKPdsGvMuiJaBz04oaa2qeoOniSpWvpQP0VS1LEzHZUkSEgqsuLB/uwHG9X6DYmjPEuqgi13WNv/OWWi8PoNdiNq5aHa/EsYk2uUOBoaTYfzi4umcc/GF6VnMGbn+eOj3JNf3zJ85tTDukdOlmkE3f0/UPBKZp2RBmBg4iPRb0noaLxlymBmc8WiLERiOai1or8WH7lAY2acoe9Oq6E5jPg+p3ip6eXPGT6Q8t8wY3fVtIlqJ4Gt/k7wdwToArB2TH2FCsz8IaniM2wU/IUptODt/merFGuYqvBxpHj9/7bX4yEhlXD9xTt80MeOGJfzC9TIvvAejHH6EDOoVn9zJz8+FXqxij6KLkyyhpIFCMWAc34Vn+9831dslE74Q0YerA+XFfS7+LtwJw1rVhSBPi4l2xRulrITXVnAthGCPtOlJpI4+DCDHyRA1UpgzUok=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1SPRMB0008.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(261009221227099003)(6133799003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?j2N4M8mOmz1pmaoeJd3a0y33g64zh8+AJGquURYsufj0fPLmFdW4fIcp38?=
 =?iso-8859-1?Q?uAY1+CgU9hXxLhIx/IbEtq6DeBxa+pdJQ3+oXlWBVETg+vbvZK1keg96xh?=
 =?iso-8859-1?Q?GG2qYmMRvDcZNGw/YaqsRPabrvJ7ltEugI5WaUccDRUhEwZjWuY7sfRm0F?=
 =?iso-8859-1?Q?eRMmcfD1eVhCr/E3rbL4MRQuGLSakddtx7UYWpn4ru0c6Miay5nXtd8xyr?=
 =?iso-8859-1?Q?wVfCGSmtMOjGYv6LTAMf4RddF586T+T7sDT8ux9ArGOj4eja+QkHYQC76t?=
 =?iso-8859-1?Q?ufiTxgfMHk2Wfw04/dbCIGw04hPxBTkJ3eDxurDLNIFQX9beYY4I5tIdah?=
 =?iso-8859-1?Q?q7ygPOabWdOiW9W6zzUkfmlAA7JUfvYhWnL4a5rGVmJJVFDpOvIyiethE8?=
 =?iso-8859-1?Q?dPd9WFZedw7/1PDxiHggTX1s8poZOZAt1mpv1tkLiEaqu9gOpOHod0vAYR?=
 =?iso-8859-1?Q?bhkQra0SOvvaYCyTjn83VQ5PT2JbGFhPCvv9LDK/trzwf5Q0AXFZSDu/OK?=
 =?iso-8859-1?Q?/fRjqyaI6TwmtD/Pi9ywUatu+7btd6fz4Ac0llMuM2P/TLu20UPYyFNLJW?=
 =?iso-8859-1?Q?hSIi87Am05EclfLVZh0CviMcjTcr0B1Wwd7qhfW1jri9C/SkvmYIzSWMmh?=
 =?iso-8859-1?Q?r3toWhO7mzTWretbwd6d8fxm1rW2fjMUBbRUv6DiJsDGG3dh3ATwDRY7WY?=
 =?iso-8859-1?Q?A/SRPlriNoScx/sxG4PlY3rgSdwBESWzakoi26e4ksi8eFixWDP8OoYcv2?=
 =?iso-8859-1?Q?cYoH9IqLb4zyP+3H9MLknDSPS3pgtyOgEm4s6E4Ew68753qs3rTRmLttnD?=
 =?iso-8859-1?Q?9q4OHkEw1v3fFFBq4t0HDJzKH7E65EiX7/ss/eeC6VdNcpkMRBM71ZiBjD?=
 =?iso-8859-1?Q?uWznENIWEnJnqwLUrIRS+/UGCn3sZPEf4DVXDLOfwU2r4IXF/ZJmaPamb1?=
 =?iso-8859-1?Q?WGVFvui+fpWdfonDuaWb+anc8QmzK5cd0VpdSaG853JQ/3bEeW15JhCgXj?=
 =?iso-8859-1?Q?h8AO9qmZ9Vmeq/sBpf8SK+pXt4Q3iaP1CKSZ8/zyRDVtzGTzk8wmqNbSSs?=
 =?iso-8859-1?Q?R3SJvOsSVH/3Z6sxVw9SeDIGQb00NkU5YPjvv1Cr3iYkSLSm4TpCFmwnja?=
 =?iso-8859-1?Q?jKC6KB/F7djOojD0IuMkLYJl1DTVNucnCmcdvrPGT5WBUTISh7yvy2QoM6?=
 =?iso-8859-1?Q?FGFfYn7KTs5kTD2rY3ZYh5S3ukZaRt0E55Iu2vxgmPqvFm1VMrzE2q7Dny?=
 =?iso-8859-1?Q?9dgyHczgs4jp20otLjGWha8fjWv1TEKQDWKwYZLIYu8R/I4gNx1kVNF2GR?=
 =?iso-8859-1?Q?OweQxDT2+0R24Kw5CKTdwhaoS489hFORb6cl8eYT09LITiSzUP1G8xGXzt?=
 =?iso-8859-1?Q?12He6wgZb0DY0H1JhbX2qSpFjXAAkXwGFIp+j5aKhZGDYMvTjWG1qaNZHC?=
 =?iso-8859-1?Q?cjkmXNh7oNGSKt8YwdVcCYkVIuJB3LUSh3Vd0H1BkVBZlZGOdw7lw5KLbS?=
 =?iso-8859-1?Q?1B+y1/xS936gioC1PaoeLfeKQfDQcLQ6m1FopKPms8mSyQ7urVkkx5eXOR?=
 =?iso-8859-1?Q?oiyOcjzyByx29tyMqjIUwgMEgsySjrf8vvkFmq+ioqCx8OJLOWEzLktzvm?=
 =?iso-8859-1?Q?6WW141CowHjaS/SlsRERuTKlEmLhSh1dEhFJ2oCESpgzgEAo7gQZBjjKMd?=
 =?iso-8859-1?Q?GqR6Y+OcxIZQFzWJkjJU5xqdw8if1QT8cdDHFX4QV4TRX2iChuOuGP5Iyr?=
 =?iso-8859-1?Q?Cjr3koA65tgHn89igXi54JE0r8JubiovyMxJPCDhpTa62A?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1SPRMB0008.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5177c5e5-06f8-4ae1-5214-08df64c030ca
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 08:54:32.4784 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OoS8G8qHzKgBR4RTfMzMxlfhcBmQ6nIaln/t9ZPx+HOQ12XJBnQnbFWvYi1613h/pm6H9Fhs114NkamJSkmWQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4088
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Hi Jesse,

> Could you mention this in the commit message of 2/2

Sure, I'll add it in the next version:

  This also fixes the recovery when MES hangs: the MES packets which
  time out before the reset leak fence seqs, so the MES ring reports
  "ring buffer is full" after the reset, and a ring whose queue reset
  failed has sched.ready cleared and was skipped by the force
  completion.

Did you test this Navi31 MES hang with v7?
If so, can I add your Tested-by?

Regards,
Dusica

-----Original Message-----
From: Zhang, Jesse(Jie) <Jesse.Zhang@amd.com>
Sent: Monday, December 28, 2026 8:59 AM
To: Milinkovic, Dusica <Dusica.Milinkovic@amd.com>; Deucher, Alexander <Ale=
xander.Deucher@amd.com>; Koenig, Christian <Christian.Koenig@amd.com>; Laza=
r, Lijo <Lijo.Lazar@amd.com>; Timur Krist=F3f <timur.kristof@gmail.com>
Cc: amd-gfx@lists.freedesktop.org; Milinkovic, Dusica <Dusica.Milinkovic@am=
d.com>
Subject: RE: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after=
 the engines are stopped

AMD General

> -----Original Message-----
> From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> Sent: Tuesday, December 22, 2026 10:29 PM
> To: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
> <Christian.Koenig@amd.com>; Lazar, Lijo <Lijo.Lazar@amd.com>; Timur
> Krist=F3f <timur.kristof@gmail.com>; Zhang, Jesse(Jie)
> <Jesse.Zhang@amd.com>
> Cc: amd-gfx@lists.freedesktop.org; Milinkovic, Dusica
> <Dusica.Milinkovic@amd.com>
> Subject: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only
> after the engines are stopped
>
> [why]
> amdgpu_device_pre_asic_reset() force completes all HW fences while the
> engines which were not hung are still running. Their memory can then
> be freed while still in use, and they can write an older seq over the
> force completed one, so the IB test after the reset times out. Seen on
> SR-IOV when a compute ring hangs while gfx is busy.
>
> [how]
> At the start of the reset only mark the pending fences as aborted:
> -ETIME for the timed out job and -ECANCELED for all others, without
> signaling them. Fences which the hardware completes during the reset
> then carry the error as well. The fallback timers are stopped and
> don't process fences during a reset.
>
> Force complete the fences in amdgpu_device_force_complete_fences()
> once the engines are stopped:
> - reset handler: between perform_reset and restore_hwcontext
> - bare metal full reset: in amdgpu_device_reinit_after_reset() once the
>   ASIC is posted and GMC is resumed, so that the UVD fence in VRAM is
>   accessible again
> - SR-IOV: right after the FLR
> - failed reset: still, so that the waiters are released
>
> Mode2 doesn't reset VCN/JPEG, those are completed as before. The rings
> are selected by fence_drv.initialized, which also covers KIQ and MES.
>
> v2: force complete after the ASIC reset, not after the suspend
> v3: handle the UVD fence in VRAM and the amdgpu_dpm_compute_clocks()
> wait
> v4: signal the UVD fences in software, stop the DPM wait on a reset
> v5: fix the DPM wait, UVD fallback timer and fence processing races
> v6: set the fence errors before the reset (Lijo, Christian), remove the
>     DPM wait in a separate patch (Timur, Christian)
> v7: force complete after the ASIC is posted instead of signaling the UVD
>     fences in software, stop the fallback timers during a reset (Lijo),
>     read the fence slots with rcu_dereference() when setting the
> errors
>
> Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   3 +
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 145 ++++++++++++++---
> ----  drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  32 ++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |   9 ++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   2 +
>  5 files changed, 137 insertions(+), 54 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> index 455505cf7762..0cb9af89c692 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
> @@ -1044,6 +1044,9 @@ void
> amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
> int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
>                                struct amdgpu_reset_context
> *reset_context);
>
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +                                      struct amdgpu_reset_context
> *reset_context);
> +
>  int amdgpu_do_asic_reset(struct list_head *device_list_handle,
>                        struct amdgpu_reset_context *reset_context);
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> index 20245502ccfa..0579d3c258df 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4971,6 +4971,72 @@ int amdgpu_device_resume(struct drm_device
> *dev, bool notify_clients)
>       return 0;
>  }
>
> +static struct dma_fence *
> +amdgpu_device_timedout_fence(struct amdgpu_device *adev,
> +                          struct amdgpu_reset_context *reset_context) {
> +     if (reset_context->reset_req_dev =3D=3D adev && reset_context->job)
> +             return &reset_context->job->hw_fence->base;
> +
> +     return NULL;
> +}
> +
> +/*
> + * Mark the pending fences as aborted before the reset, so that
> +fences which
> + * the hardware still completes during the reset carry the error as well=
.
> + * They are only signaled by amdgpu_device_force_complete_fences().
> +The
> + * fallback timers are stopped, they don't process fences during a reset=
.
> + */
> +static void amdgpu_device_set_fence_reset_errors(struct amdgpu_device
> *adev,
> +                                              struct
> + amdgpu_reset_context
> *reset_context) {
> +     struct dma_fence *fence =3D amdgpu_device_timedout_fence(adev,
> reset_context);
> +     int i;
> +
> +     for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +             struct amdgpu_ring *ring =3D adev->rings[i];
> +
> +             if (!ring || !ring->fence_drv.initialized)
> +                     continue;
> +
> +             timer_delete_sync(&ring->fence_drv.fallback_timer);
> +             amdgpu_fence_driver_set_reset_errors(ring, fence);
> +     }
> +}
Hi Dusica,

We see the GPU recovery fail on Navi31 when MES hangs: the MES packets that=
 time out before the MODE1 reset leave a stale fence seq ("MES ring buffer =
is full" after the reset), and a ring whose queue reset failed is skipped b=
y the force completion. Your series contains the fixes for both, see https:=
//lists.freedesktop.org/archives/amd-gfx/2026-December/161739.html

Could you mention this in the commit message of 2/2, e.g.:

  This also fixes the recovery when MES hangs: fence seqs leaked by
  timed out MES packets ("MES ring buffer is full" after the reset),
  and rings skipped because a failed queue reset cleared sched.ready.

Thanks,
Jesse
> +
> +/**
> + * amdgpu_device_force_complete_fences - force complete all HW fences
> +for a reset
> + *
> + * @adev: amdgpu_device pointer
> + * @reset_context: amdgpu reset context pointer
> + *
> + * Called once the engines are stopped, otherwise their memory can be
> +freed
> + * while in use and they can overwrite the force completed seq. A
> +failed
> + * reset still calls it to release the waiters.
> + *
> + * The rings are selected by fence driver, since stopping the engines
> +clears
> + * sched.ready of some of them (KIQ, MES, VPE).
> + */
> +void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
> +                                      struct amdgpu_reset_context
> *reset_context) {
> +     struct dma_fence *fence =3D amdgpu_device_timedout_fence(adev,
> reset_context);
> +     int i;
> +
> +     amdgpu_fence_driver_isr_toggle(adev, true);
> +
> +     for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +             struct amdgpu_ring *ring =3D adev->rings[i];
> +
> +             if (!ring || !ring->fence_drv.initialized)
> +                     continue;
> +
> +             amdgpu_fence_driver_force_completion(ring, fence);
> +     }
> +
> +     amdgpu_fence_driver_isr_toggle(adev, false); }
> +
>  /**
>   * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
>   *
> @@ -4998,6 +5064,9 @@ static int amdgpu_device_reset_sriov(struct
> amdgpu_device *adev,
>       if (r)
>               return r;
>
> +     /* the VF engines only stop with the FLR done by the host */
> +     amdgpu_device_force_complete_fences(adev, reset_context);
> +
>       amdgpu_ras_clear_err_state(adev);
>       amdgpu_irq_gpu_reset_resume_helper(adev);
>
> @@ -5254,61 +5323,15 @@ int amdgpu_device_link_reset(struct
> amdgpu_device *adev)  int amdgpu_device_pre_asic_reset(struct
> amdgpu_device *adev,
>                                struct amdgpu_reset_context
> *reset_context)  {
> -     struct amdgpu_job *job =3D NULL;
> -     struct dma_fence *fence =3D NULL;
>       struct amdgpu_device *tmp_adev =3D reset_context->reset_req_dev;
>       bool need_full_reset =3D
>               test_bit(AMDGPU_NEED_FULL_RESET, &reset_context-
> >flags);
>       int i, r;
>
> -     if (reset_context->reset_req_dev =3D=3D adev)
> -             job =3D reset_context->job;
> -
>       if (amdgpu_sriov_vf(adev))
>               amdgpu_virt_pre_reset(adev);
>
> -     amdgpu_fence_driver_isr_toggle(adev, true);
> -
> -     if (job)
> -             fence =3D &job->hw_fence->base;
> -
> -     /* block all schedulers and reset given job's ring */
> -     for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> -             struct amdgpu_ring *ring =3D adev->rings[i];
> -
> -             if (!amdgpu_ring_sched_ready(ring))
> -                     continue;
> -
> -             /* after all hw jobs are reset, hw fence is meaningless, so
> force_completion */
> -             amdgpu_fence_driver_force_completion(ring, fence);
> -     }
> -
> -     /*
> -      * MES scheduler rings have no drm scheduler, so they are missed by
> the
> -      * loop above. Realign their polling fence too (one per XCC), other=
wise
> the
> -      * first post-reset submission polls forever on a stale seq. sched.=
ready
> is
> -      * only set while the driver owns the ring.
> -      */
> -     for (i =3D 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
> -             struct amdgpu_ring *mes_ring =3D &adev->mes.ring[i];
> -
> -             if (mes_ring->fence_drv.initialized && mes_ring->sched.read=
y)
> -                     amdgpu_fence_driver_force_completion(mes_ring,
> fence);
> -     }
> -
> -     /*
> -      * KIQ rings are polling-fence/no_scheduler like MES, so realign th=
eir
> -      * fence too (one ring per XCC), otherwise the first post-reset KIQ
> -      * submission polls forever on a stale seq.
> -      */
> -     for (i =3D 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
> -             struct amdgpu_ring *kiq_ring =3D &adev->gfx.kiq[i].ring;
> -
> -             if (kiq_ring->fence_drv.initialized && kiq_ring->sched.read=
y)
> -                     amdgpu_fence_driver_force_completion(kiq_ring,
> fence);
> -     }
> -
> -     amdgpu_fence_driver_isr_toggle(adev, false);
> +     amdgpu_device_set_fence_reset_errors(adev, reset_context);
>
>       r =3D amdgpu_reset_prepare_hwcontext(adev, reset_context);
>       /* If reset handler not implemented, continue; otherwise return
> */ @@ -5383,6 +5406,14 @@ int amdgpu_device_reinit_after_reset(struct
> amdgpu_reset_context *reset_context)
>                               if (r)
>                                       goto out;
>
> +                             /*
> +                              * The engines are stopped and VRAM,
> + where
> the
> +                              * UVD fence is, is accessible again.
> +                              */
> +                             if (reset_context->method !=3D
> AMD_RESET_METHOD_ON_INIT)
> +
>       amdgpu_device_force_complete_fences(tmp_adev,
> +
> reset_context);
> +
>                               vram_lost =3D
> amdgpu_device_check_vram_lost(tmp_adev);
>
>                               if (!test_bit(AMDGPU_SKIP_COREDUMP,
> &reset_context->flags)) @@ -5547,6 +5578,11 @@ int
> amdgpu_do_asic_reset(struct list_head *device_list_handle,
>               }
>       }
>
> +     /* after a full reset amdgpu_device_reinit_after_reset() does that =
*/
> +     if (!need_full_reset)
> +             list_for_each_entry(tmp_adev, device_list_handle, reset_lis=
t)
> +                     amdgpu_device_force_complete_fences(tmp_adev,
> reset_context);
> +
>       if (!r && amdgpu_ras_intr_triggered()) {
>               list_for_each_entry(tmp_adev, device_list_handle, reset_lis=
t) {
>                       amdgpu_ras_reset_error_count(tmp_adev,
> @@ -5820,8 +5856,10 @@ static int amdgpu_device_asic_reset(struct
> amdgpu_device *adev,
>       if (amdgpu_sriov_vf(adev)) {
>
>               /* Bail out of reset early */
> -             if (amdgpu_ras_is_rma(adev))
> +             if (amdgpu_ras_is_rma(adev)) {
> +                     amdgpu_device_force_complete_fences(adev,
> reset_context);
>                       return -ENODEV;
> +             }
>
>               if (amdgpu_ras_get_fed_status(adev) ||
> amdgpu_virt_rcvd_ras_interrupt(adev)) {
>                       dev_dbg(adev->dev, "Detected RAS error, wait for
> FLR completion\n"); @@ -5834,12 +5872,21 @@ static int
> amdgpu_device_asic_reset(struct amdgpu_device *adev,
>                       amdgpu_virt_release_full_gpu(adev, true);
>                       goto retry;
>               }
> -             if (r)
> +             if (r) {
> +                     /* the FLR may have never happened, still
> + release the
> waiters */
> +                     amdgpu_device_force_complete_fences(adev,
> reset_context);
>                       adev->asic_reset_res =3D r;
> +             }
>       } else {
>               r =3D amdgpu_do_asic_reset(device_list, reset_context);
>               if (r && r =3D=3D -EAGAIN)
>                       goto retry;
> +             if (r) {
> +                     /* the ASIC may have never been reset, still
> + release the
> waiters */
> +                     list_for_each_entry(tmp_adev, device_list,
> + reset_list)
> +
>       amdgpu_device_force_complete_fences(tmp_adev,
> +
> reset_context);
> +             }
>       }
>
>       list_for_each_entry(tmp_adev, device_list, reset_list) { diff
> --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> index 83bd18f3bfac..414d3f3f71c9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> @@ -260,6 +260,12 @@ static void amdgpu_fence_fallback(struct
> timer_list
> *t)
>       struct amdgpu_ring *ring =3D timer_container_of(ring, t,
>
> fence_drv.fallback_timer);
>
> +     /* don't touch the fence memory during a reset, check again later *=
/
> +     if (amdgpu_in_reset(ring->adev)) {
> +             amdgpu_fence_schedule_fallback(ring);
> +             return;
> +     }
> +
>       if (amdgpu_fence_process(ring))
>               dev_warn(ring->adev->dev,
>                        "Fence fallback timer expired on ring %s\n", @@
> -
> 672,13 +678,15 @@ void amdgpu_fence_driver_set_error(struct
> amdgpu_ring *ring, int error)  }
>
>  /**
> - * amdgpu_fence_driver_force_completion - force signal latest fence
> of ring
> + * amdgpu_fence_driver_set_reset_errors - mark the pending fences as
> + aborted
>   *
> - * @ring: fence of the ring to signal
> + * @ring: ring which contains the fences
>   * @timedout_fence: fence of the timedout job
>   *
> + * Set -ETIME on the timedout fence and -ECANCELED on all other
> + pending fences
> + * of the ring, without signaling them.
>   */
> -void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
> +void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
>                                         struct dma_fence
> *timedout_fence) {
>       struct amdgpu_fence_driver *drv =3D &ring->fence_drv; @@ -688,17
> +696,31 @@ void amdgpu_fence_driver_force_completion(struct
> amdgpu_ring *ring,
>       for (unsigned int i =3D 0; i <=3D drv->num_fences_mask; ++i) {
>               struct dma_fence *fence;
>
> -             fence =3D rcu_dereference_protected(drv->fences[i],
> -                                               lockdep_is_held(&drv-
> >lock));
> +             /* amdgpu_fence_process() clears the slots without the
> + lock
> */
> +             rcu_read_lock();
> +             fence =3D rcu_dereference(drv->fences[i]);
>               if (fence && !dma_fence_is_signaled_locked(fence)) {
>                       if (fence =3D=3D timedout_fence)
>                               dma_fence_set_error(fence, -ETIME);
>                       else
>                               dma_fence_set_error(fence, -ECANCELED);
>               }
> +             rcu_read_unlock();
>       }
>       spin_unlock_irqrestore(&drv->lock, flags);
> +}
>
> +/**
> + * amdgpu_fence_driver_force_completion - force signal latest fence
> +of ring
> + *
> + * @ring: fence of the ring to signal
> + * @timedout_fence: fence of the timedout job
> + *
> + */
> +void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
> +                                       struct dma_fence *timedout_fence)=
 {
> +     amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
>       amdgpu_fence_write(ring, ring->fence_drv.sync_seq);
>       amdgpu_fence_process(ring);
>  }
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> index 8b8cd8f905e1..007eae9499a3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
> @@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct
> amdgpu_device *adev,  {
>       int ret;
>       struct amdgpu_reset_handler *reset_handler =3D NULL;
> +     struct amdgpu_device *tmp_adev;
>
>       if (adev->reset_cntl)
>               reset_handler =3D adev->reset_cntl->get_reset_handler(
> @@ -270,6 +271,14 @@ int amdgpu_reset_perform_reset(struct
> amdgpu_device *adev,
>       if (ret)
>               return ret;
>
> +     /* prepare_hwcontext doesn't stop all engines, only the reset does =
*/
> +     if (reset_context->method !=3D AMD_RESET_METHOD_ON_INIT &&
> +         reset_context->reset_device_list) {
> +             list_for_each_entry(tmp_adev, reset_context-
> >reset_device_list,
> +                                 reset_list)
> +                     amdgpu_device_force_complete_fences(tmp_adev,
> reset_context);
> +     }
> +
>       return reset_handler->restore_hwcontext(adev->reset_cntl,
>                                               reset_context);  } diff
> --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> index 107f4a1e64b2..0a71cc941de9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -157,6 +157,8 @@ struct amdgpu_fence {  extern const struct
> drm_sched_backend_ops amdgpu_sched_ops;
>
>  void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int
> error);
> +void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
> +                                       struct dma_fence
> +*timedout_fence);
>  void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
>                                         struct dma_fence
> *timedout_fence); void amdgpu_ring_set_fence_errors_and_reemit(struct
> amdgpu_ring *ring,
> --
> 2.53.0


