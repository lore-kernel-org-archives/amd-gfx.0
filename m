Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B738606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 07:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yRGy4H8A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D32F610E18E;
	Mon, 28 Dec 2026 07:58:57 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012049.outbound.protection.outlook.com
 [40.93.195.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FF2D10E18E
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 07:58:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OyDOH4PF8KSeeMjSn+rGJca3ew/youg4cNsanLBRODhtOnnMfjuFphuKlrASUO0pTTGQQXRlI79welohsuyAV03Zzb9DlPEk5/pLbUh5U1yYbZ646EqfJ4ql1kZguxRjTRQ7yLEpDOGnuV7L5rXf7y0eVzBtQ+sTzlxmu7GNhSNNHwFTBvoMcNiOqgHAwPnHC36nBneBbAqChsI+7RiRQHS76eCd7BlJegM/R+QzoUxCjug/Hdx5ahY/LckLA43KE6Mwu8j9T6Jr6bHItd0qaWU7O31blymdDdGncDphms+Ju4r11Ozm8OdjAYj+vDM+5WPvSxaqkc+X7wm/jWIzcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NEFHUwY6Y+xWjwFLhgL94At3/SSs6KojXu0lvWs3MNY=;
 b=TSemkPqblA1It+7eD33FoC1TiF5z2MGWreSQmFtdM0G9vsli+D3BG5cRdOrwnKJH4pko9ovedgu9iNaSMk9Om1wNyQ11Et7uKSr53o1H5Bq2/dcAR5IhH9g3dBalZr0Qh6j2LdPFtQFiwZiKN6CZ2wLpadc4Zn7E+sUPUDwvV6DyZdfLyEBabMDnXP2guVIZzpf7ZW/hTShqMJEXyiMYi2RXZzJQH6Wl9HSqi6pZC752FvkZT9ZDwHmmNnqnyY5tf2uWLERmM8DYMcx9KQ706d8IFHP1jVNTYG6dp6szoteM4gE+OSQ8Q0yYME/KSaUcPvlGnsGwbe50j4x2eA9sQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NEFHUwY6Y+xWjwFLhgL94At3/SSs6KojXu0lvWs3MNY=;
 b=yRGy4H8AQHnxR0DTnAcb4YhuAjXqnMqy00YVB4nOc7C6WNpTql2GlacMNA9iW2lbrQ3Xih/Tk4HeSC+tWZ2amBJ8pp2qSVh8EdJgSlhgeCsKUjnU9wl1Qok9rvVqM4vnH7+3CvHohGfSULY9GKgxefGPYkZx5328s+foKillqlY=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by IA3PR12MB499095.namprd12.prod.outlook.com (2603:10b6:208:711::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:58:48 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:58:48 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Lazar, Lijo" <Lijo.Lazar@amd.com>, =?iso-8859-1?Q?Timur_Krist=F3f?=
 <timur.kristof@gmail.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "Milinkovic, Dusica" <Dusica.Milinkovic@amd.com>
Subject: RE: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after
 the engines are stopped
Thread-Topic: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after
 the engines are stopped
Thread-Index: AQHdkiDa2GHUXT/pzUyOGFs3nlfSb7dyHaHw
Date: Mon, 28 Dec 2026 07:58:48 +0000
Message-ID: <DM4PR12MB51529F441EE502033E8BF5E7E322A@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-3-Dusica.Milinkovic@amd.com>
In-Reply-To: <20261222142840.18992-3-Dusica.Milinkovic@amd.com>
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
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|IA3PR12MB499095:EE_
x-ms-office365-filtering-correlation-id: fe14a5ed-37d9-4d92-a717-08df64b86794
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|38070700021|261102123227099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009221227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: nxfjrxECW2ihoYLqeRGJ4BCsfnJCinu2TTMhra3SgKy2vZIp2qpg5ANb8kD0Fg0E6SagRRXMg4wVlFno0SNiizoVYz4VGWH6o0hSA+aqb5/o4xqV8wQnBAf0GuN0VxiWRd4zFZXZFQceec5kmqt5tx7wtj6aQBKPWS7e7W0Yci20V4yb4oxTvgQbpObdNgtlhDfCKFefU6kYb20eaeTZSREVrdjyCNIHkwbM/LDBVLDbeZMab8ubPJnLIT+oAfiHQOOdYXwhkvTIP+W8xr4WLJd4yXR6nQKkCh7i7ug0114yClTfF5pYW4OOpNMwBCBTI9GvPRJneMWz5TXyktWdl/SmOWGUSoERuHEizyoowIZ6bstEnM1PhblfgIl1e0ZcoclpwT+lFdDIViqrGbjTJxXp/DU/Bo2+KbCHHN6zk0PDc8HmccWT1pUBOCHHKKS49vcFOao1OfJsgiNSZJEK4maiUp344x0SlMc7cvLmRN8TPZRaIUdOMEubWWtLH3VXPLt1IVJtIcmbGrpCnKkwAwrdCe9JU/YVl6nEpl5A1UyBFBQQQajVKEgEy1NVwrmeFVyweZDIS/alf7zWt4blwOG260UlSa7gwgR/SHERzyBA76AtN1ZYGYUA7g1fJ4POJbLI5yXLxlar3ag1/EZEoYH7WByaeRSkmuSntkdfS8g=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?0vDYwKugKweSg5A8E+fiQidEqg0Q4nejagrFXbFXGxECrkkZ5LuLwK6Sq1?=
 =?iso-8859-1?Q?4cor3JkwUq1Lr/6oUZ9+nkod47ek2/xy6Et/dJBZY9FGDBpFCkZykVRt3G?=
 =?iso-8859-1?Q?gIPja9FDKVT5rXuqEZUlinqZJs0QEIHfqG0zDDmk5j/a4ZK8G8DFunQvpv?=
 =?iso-8859-1?Q?D0i1DhcwjURuDSbwWutZqXeRVSUZQ0U0M7W58ZzjXZzE9NQIgyOM1GIH9R?=
 =?iso-8859-1?Q?bmKYe3P1OuX09nrlA/NyVYVwp1bnRZe1xrXGAU07NmJ2kpTNRYQFlKZUCv?=
 =?iso-8859-1?Q?TOyRsU1h8XxWmHNuDKAr+huEv1iXpvFkQRDKuM0xunUbC/0W7sP0MJ+l0n?=
 =?iso-8859-1?Q?172KSuPDi/0B5QDMA1uBTqIUUBCZSNA54V9wzosU9TwP6CeakazIMat0Hx?=
 =?iso-8859-1?Q?Z/Cr3eqHWI6Jyec3021bKMzrGC7Xelv6u9wZTqu4X5WOr3XsFqe4LsyXN9?=
 =?iso-8859-1?Q?YIgMQpoO890YeqirDiFv7mrXIGaAbnfChT2uxvm2kP/NNtR0qorGtOx2v1?=
 =?iso-8859-1?Q?j67xJnLYqHoV4MQcXOcHqDFtlc/oSvUOGVwciD81VXi3DNGk2sMUo0eT3r?=
 =?iso-8859-1?Q?zTNpbvKRos6LIRquJ5obpvtRPsbzn4fP5U/Vo+m8/WUXhD4ptEqAY4E7o+?=
 =?iso-8859-1?Q?JuRmiyN5Vxdx7ejLxfCSPkebTdll03Rum78v82rmh4k7jS3y48/Qg64+I4?=
 =?iso-8859-1?Q?awTaa56ZCwDe89wEs/3MbxNwji4Ta30eZNNCkucbyFRX7PuflZoaLPHCBz?=
 =?iso-8859-1?Q?jnyuzOCpCxyG3+mWePmLZsgtmKApOf5wUeHaaJOFXp+1tq0JRQCdGZUUjB?=
 =?iso-8859-1?Q?l6GgrK9Ym5h22aUbgHmGtJlIcKe23jJGN+r+jMfeILIwOFHNin3dLcZE6K?=
 =?iso-8859-1?Q?IXngrxawD5sLOuS6IAFot6vEN+UTg1QrtlzAjKTRCxDNGepS9ex95MWyKJ?=
 =?iso-8859-1?Q?xx+EnffSyKKLcgIRRdQLXuyO1ZgxEr069y7tH6cjWMeg3JXIhzLl3zrid0?=
 =?iso-8859-1?Q?6H2pDxTtRC3OSo41XE1o1WOgigaLRiYGarBQ6q1+jiQK1UmTT64ZbM0cnb?=
 =?iso-8859-1?Q?/MRINzbzikWWy/061nk+oz+CaHFAVyQaSc/LKVP1BZq8gPv7ZQmEEDRdjR?=
 =?iso-8859-1?Q?/tnELTejQDe6q3evjvdAZPTByrUwWfTIbBBJxTxLNk5DAFYaHscyvTgmsa?=
 =?iso-8859-1?Q?+8UiUAx9UOiclYcmHXcj0qsg44i7Y/3fXZezOgrA/qRGwqsoqigWutvTLl?=
 =?iso-8859-1?Q?MEwCnqurnDVlQfaXi3SjbuBi9ybCNY3srdnWI47nYvZ56VwJfIgdoZNg0u?=
 =?iso-8859-1?Q?LhopYS4bgqlHs5ggDrSu0aaMKYgLeA8zfmET0ZowblNaZUgTtcNI1mU78m?=
 =?iso-8859-1?Q?jH4wYP/AWfPK/CLT0KYjXvNx3Xcq/mouLS1N3oMCG12jghyi3vHFSyoyeF?=
 =?iso-8859-1?Q?7XIZ2kAyLCyrb1LKEooLS9W90DLeF/FRNFFKXPYY9FUfp80P0aLkeQ85ql?=
 =?iso-8859-1?Q?OPiA47kIFD8J20LFudhwOr4OFc5F8OECaZDFl8f1NG4ES+OzC53H5LDtlE?=
 =?iso-8859-1?Q?cd50nqtcTKcPkFIB3LogEr5YAQV2kHPGIrcko0IYj1gydkZuQM0HHdEjy8?=
 =?iso-8859-1?Q?H6SCJGbIvcHxQZUnUWfJZwGbjvqb8qbJYzqFD2tTbYlgNoRyduVDyHPgkV?=
 =?iso-8859-1?Q?pSyuILW8Yg2lddlCQQJjstBtAmJqhDR+NwxBD/ltklIfHQ0/a8YTo4B/qI?=
 =?iso-8859-1?Q?Gswulf2KeLRj8qr4GfU+7xoNE0rGM9XlXa/zzGQnVKG1Ut?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe14a5ed-37d9-4d92-a717-08df64b86794
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 07:58:48.3823 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dj3VFHRhFAqbzUzrkfgKWJH6LUnAjH6WjCBSGmudIeMHpHqQQdsq0ZV127QxzxyrXS8SIXcQXmvvF1by5Kz6dA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB499095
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

> -----Original Message-----
> From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
> Sent: Tuesday, December 22, 2026 10:29 PM
> To: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
> <Christian.Koenig@amd.com>; Lazar, Lijo <Lijo.Lazar@amd.com>; Timur
> Krist=F3f <timur.kristof@gmail.com>; Zhang, Jesse(Jie)
> <Jesse.Zhang@amd.com>
> Cc: amd-gfx@lists.freedesktop.org; Milinkovic, Dusica
> <Dusica.Milinkovic@amd.com>
> Subject: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after
> the engines are stopped
>
> [why]
> amdgpu_device_pre_asic_reset() force completes all HW fences while the
> engines which were not hung are still running. Their memory can then be f=
reed
> while still in use, and they can write an older seq over the force comple=
ted one,
> so the IB test after the reset times out. Seen on SR-IOV when a compute r=
ing
> hangs while gfx is busy.
>
> [how]
> At the start of the reset only mark the pending fences as aborted:
> -ETIME for the timed out job and -ECANCELED for all others, without signa=
ling
> them. Fences which the hardware completes during the reset then carry the
> error as well. The fallback timers are stopped and don't process fences d=
uring a
> reset.
>
> Force complete the fences in amdgpu_device_force_complete_fences() once
> the engines are stopped:
> - reset handler: between perform_reset and restore_hwcontext
> - bare metal full reset: in amdgpu_device_reinit_after_reset() once the
>   ASIC is posted and GMC is resumed, so that the UVD fence in VRAM is
>   accessible again
> - SR-IOV: right after the FLR
> - failed reset: still, so that the waiters are released
>
> Mode2 doesn't reset VCN/JPEG, those are completed as before. The rings ar=
e
> selected by fence_drv.initialized, which also covers KIQ and MES.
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
>     read the fence slots with rcu_dereference() when setting the errors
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
> amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);  int
> amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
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
> + * Mark the pending fences as aborted before the reset, so that fences
> +which
> + * the hardware still completes during the reset carry the error as well=
.
> + * They are only signaled by amdgpu_device_force_complete_fences(). The
> + * fallback timers are stopped, they don't process fences during a reset=
.
> + */
> +static void amdgpu_device_set_fence_reset_errors(struct amdgpu_device
> *adev,
> +                                              struct amdgpu_reset_contex=
t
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

We see the GPU recovery fail on Navi31 when MES hangs: the MES packets
that time out before the MODE1 reset leave a stale fence seq ("MES
ring buffer is full" after the reset), and a ring whose queue reset
failed is skipped by the force completion. Your series contains the
fixes for both, see
https://lists.freedesktop.org/archives/amd-gfx/2026-December/161739.html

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
>       /* If reset handler not implemented, continue; otherwise return */
> @@ -5383,6 +5406,14 @@ int amdgpu_device_reinit_after_reset(struct
> amdgpu_reset_context *reset_context)
>                               if (r)
>                                       goto out;
>
> +                             /*
> +                              * The engines are stopped and VRAM, where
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
>                       dev_dbg(adev->dev, "Detected RAS error, wait for FL=
R
> completion\n"); @@ -5834,12 +5872,21 @@ static int
> amdgpu_device_asic_reset(struct amdgpu_device *adev,
>                       amdgpu_virt_release_full_gpu(adev, true);
>                       goto retry;
>               }
> -             if (r)
> +             if (r) {
> +                     /* the FLR may have never happened, still release t=
he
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
> +                     /* the ASIC may have never been reset, still releas=
e the
> waiters */
> +                     list_for_each_entry(tmp_adev, device_list, reset_li=
st)
> +
>       amdgpu_device_force_complete_fences(tmp_adev,
> +
> reset_context);
> +             }
>       }
>
>       list_for_each_entry(tmp_adev, device_list, reset_list) { diff --git
> a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> index 83bd18f3bfac..414d3f3f71c9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> @@ -260,6 +260,12 @@ static void amdgpu_fence_fallback(struct timer_list
> *t)
>       struct amdgpu_ring *ring =3D timer_container_of(ring, t,
>                                                     fence_drv.fallback_ti=
mer);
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
>                        "Fence fallback timer expired on ring %s\n", @@ -
> 672,13 +678,15 @@ void amdgpu_fence_driver_set_error(struct
> amdgpu_ring *ring, int error)  }
>
>  /**
> - * amdgpu_fence_driver_force_completion - force signal latest fence of r=
ing
> + * amdgpu_fence_driver_set_reset_errors - mark the pending fences as
> + aborted
>   *
> - * @ring: fence of the ring to signal
> + * @ring: ring which contains the fences
>   * @timedout_fence: fence of the timedout job
>   *
> + * Set -ETIME on the timedout fence and -ECANCELED on all other pending
> + fences
> + * of the ring, without signaling them.
>   */
> -void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
> +void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
>                                         struct dma_fence *timedout_fence)
> {
>       struct amdgpu_fence_driver *drv =3D &ring->fence_drv; @@ -688,17
> +696,31 @@ void amdgpu_fence_driver_force_completion(struct
> amdgpu_ring *ring,
>       for (unsigned int i =3D 0; i <=3D drv->num_fences_mask; ++i) {
>               struct dma_fence *fence;
>
> -             fence =3D rcu_dereference_protected(drv->fences[i],
> -                                               lockdep_is_held(&drv-
> >lock));
> +             /* amdgpu_fence_process() clears the slots without the lock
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
> + * amdgpu_fence_driver_force_completion - force signal latest fence of
> +ring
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
>                                               reset_context);
>  }
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> index 107f4a1e64b2..0a71cc941de9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -157,6 +157,8 @@ struct amdgpu_fence {  extern const struct
> drm_sched_backend_ops amdgpu_sched_ops;
>
>  void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error);
> +void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
> +                                       struct dma_fence *timedout_fence)=
;
>  void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
>                                         struct dma_fence *timedout_fence)=
;
> void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
> --
> 2.53.0

