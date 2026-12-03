Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0175606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 08:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nHNkJilU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D43C10FFEF;
	Thu,  3 Dec 2026 08:58:54 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010044.outbound.protection.outlook.com [52.101.46.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2171910FFEF
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 08:58:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OzUM4PGBPoQ73VAn7iCz54vBAjir0AegMV/zFHwjtCqy+iasAkJXMZH66NgAXuQnsQfzK/vRIaUZ1m1xtnBIaaI9kgS81S8JMg2bcY4zgJlB062rlkSoOdMP8872bPRvnfW6elhkRdOHq/06kby0HK/XPKn07TIx5I57nW3zyyGoW2xNzy+rYg8CjNO+sqUeTgXmjU88SeAsgxXUfggjVBhBup7C123Q44KCpK+FjmyZqS0LBgMCrUQz/7/QiD/5K835Wm5Uv+V4M9s2Sf7AjSGaWiOaQ3ixlq1dGHLrttvQjBCz9z04z2IlwRSPDA4bKS6WqYlFw+l7o94WgAPSOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aAbd21NSU/Nu9VecJYrpXrz2eizaDTG8TKBw+WHSL5Q=;
 b=WTIS/d62p0XOHcmzrE0PTwJlX6oVacZgkYPAzFu3yfI/09x48znJ2HbUvu0Ms6gIUaHSkOgC+vpizf45iTgmyMQP9vag2GmBblTEidRA4ZYequoziDV/iMUXSFfVJHQCsTVZxQE2HqAc6QSmV0X6C/VOUEp4cGjEzO0fScYpWiRj0E6kWBoFQT9mjV1zQ/VFiaRXpH5TuJwXtyNrP0lYfm+cx8WO5xqM9Ph0L6zKg6mocimxyLX7szItTzEyYqVK7WRV1H1Dqp1PRXmqUZRK5lv1TmKyqOSipM50CxMISxu8OTf8fSdvG+NhBcnJYxcr4D9QZ61MpkjS2pnzk1gOsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aAbd21NSU/Nu9VecJYrpXrz2eizaDTG8TKBw+WHSL5Q=;
 b=nHNkJilUuT0vCwPN92p6q2yk99nmzG9syrdkTf68U0quYOFSuvT49zB+zXE35iVh8gN4Ubox4HDa15onR552tpGDXDBb72OVfuPBSvlxpdAjWZydCvJMHQhccZuY0/uLoLRNT1bkGgcnFWe8LaVZO4Dg1a1XDQ0BC+dMZ7MORVQ=
Received: from DM4PR12MB5152.namprd12.prod.outlook.com (2603:10b6:5:393::16)
 by PH0PR12MB8051.namprd12.prod.outlook.com (2603:10b6:510:26d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 08:58:41 +0000
Received: from DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d]) by DM4PR12MB5152.namprd12.prod.outlook.com
 ([fe80::8874:ea43:ba4a:e73d%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 08:58:41 +0000
From: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>
To: "Zhang, Jesse(Jie)" <Jesse.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "timur.kristof@gmail.com"
 <timur.kristof@gmail.com>
CC: "Koenig, Christian" <Christian.Koenig@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>, Mario Sopena-Novales <Mario.Novales@amd.com>, "Rastogi, 
 Manu" <Manu.Rastogi@amd.com>, "Zhu, Jiongyu (Joey)" <Jiongyu.Zhu@amd.com>
Subject: RE: [PATCH v5 09/15] drm/amdgpu/gfx12: add a gfx engine soft reset
Thread-Topic: [PATCH v5 09/15] drm/amdgpu/gfx12: add a gfx engine soft reset
Thread-Index: AQHdfYly6oGTDiOdXkWxh8auRtXecbdLDb+w
Date: Thu, 3 Dec 2026 08:58:41 +0000
Message-ID: <DM4PR12MB51524125CB126A02798E2447E34B2@DM4PR12MB5152.namprd12.prod.outlook.com>
References: <20261126093417.192538-1-Jesse.Zhang@amd.com>
 <20261126093417.192538-9-Jesse.Zhang@amd.com>
In-Reply-To: <20261126093417.192538-9-Jesse.Zhang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: Alexander.Deucher@amd.com,timur.kristof@gmail.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-03T08:58:06.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5152:EE_|PH0PR12MB8051:EE_
x-ms-office365-filtering-correlation-id: 030a6a30-bc1d-433d-8102-08df511ba0de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: bESXInciYv2xP6xRS/l/gPKjGH78+QvDYqvi6puXHVBNKnD9PXDZuukGxGehmJybAFplWNRfBT/9QOx+T1qs+J0ugJBIyFMZR3rctSywZ6pT6VXMC8C7ZEPw9QGwgt6OVP0EulFwmraOdo8hsvV7HwL6mhDFDvEbzdFjTWznSbyTyrml312DVPOJpzyBfqAA4Jzux1NICqMx6Hl/PZnGdnzfyjOQx3YI1HHivt4Em+dlzymeCwUPHEn1OkyQxJes8kibb+bMC2locgYZj1TS7yLI0z8Qlc0oYkMW0U8nqX9EaRMVK8Br8a6mjZ07aKkcmgFaBMMc//xTznAFGxsbum4E5ooisJdLiSyZFzqmCm5EDHiv4qO1+TY3fIeJ8wTEMgf3lKSk/7IF6O3xRBfF30xlHI4zS4cb302q2biWK3CpX7C1FSfyRYqteQ8K0WjCjWO9oYzXLv5p1bKiBe3IrSAfqzKFV96QlQdpDnqbtnca7xz6JWNWjztFYTLgCi433F/EyzKTLgc2c+zB6wILIWJHnQecfs2tcw0xSKP9hMdZly6MGiNkgcJoLu0nIqpWjO0F1WS3TlHhEAyDhS7+dmSawHibSqHZ4Mdyhs8oMLtNHlDA/BdGA1n5UARkhNv7ZbnzF9POkIQ3UbQL/rToRB9/Fqe3iFiDf31KUhVx8W4v//uVxuwYy4V/OXOLemxuhK6aDpgQjwCZEOcS6M4T0zfCHvEEXDLkY0Fxc02jWCY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5152.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?jzB8WO0uEJkMN2GaPimST+6sF5FU4Hlik3WS6ydL5Mmwif6/ZiUhDyXWl8Cn?=
 =?us-ascii?Q?5VY86ZLhON/SoHtzbGOCdz8aCSa0u98bb1pQt14CZbNzz9kBhvtd+ofEvzji?=
 =?us-ascii?Q?1KBmoGZceYW+ttAt7Up6Zgs1+ISpPAodooDaXAAvuBPQiG4hVg3zMx9mvHLW?=
 =?us-ascii?Q?MR3jbUb0K8GYVpaQ/5D2TQ/sxO2chf3ELhenlRjgWxA3+blRO0Fhj+HtkUz2?=
 =?us-ascii?Q?9utsuBTvc5j4iTwBR6DrXMJKEwCwHMWXHETy/gdPiTv6EcVsxoOJaV6u9vde?=
 =?us-ascii?Q?cw1RYAiqwraRVxBE7aoaQ71z8f6W2CNVSJc0aHthveMODNJRIrbL4FTfWVPs?=
 =?us-ascii?Q?HDZErAUUtghzVGj8Fg2pNfMAqoBiveVM07aN/6KMe4U4FCl+FxcGnEVPZ5qY?=
 =?us-ascii?Q?wyl56b5yl+08gzJ3Jdu8T+E5tgXiZZ4YXMFRiMc9rMYCilITsoXwnM0ipviH?=
 =?us-ascii?Q?IpmV34vTtkLG1Qc609NaMjHXCdq6+9L9KtGS43+DoymNFn5l8y6O0fKxMYLd?=
 =?us-ascii?Q?FZr9al0mxOvx5JcA7EzMnT2/viMi5hOFjxm9dDjU6CgyQQJyYemNRbkareFj?=
 =?us-ascii?Q?G1unUftfdg9z9i2492Fz159rcm5sreTO9CTIxNG2G2urpGFy/Af4964K5+NW?=
 =?us-ascii?Q?QK52Fjq55IUuc3mOXfgiOa1tXILzzdisg/HPkLkCCzbjVcEE7znIy2PxtdzW?=
 =?us-ascii?Q?Xhcoi+5ms+FZfobQnARmM+6wgYvMARGiLwWGm9DNnBEd3Spf1MiY60jiluFU?=
 =?us-ascii?Q?VCSNSfw6gi2msCw11lmuLQF4413S+LmzBU8KROyqgzBUcYGSG64TO6HrBVK2?=
 =?us-ascii?Q?DVO0IgPbmXqMF6vs3OJZY6iThodne7cPe+LmhvOIsqExxrHel/tuL5LH746M?=
 =?us-ascii?Q?4CcubCj1G81sULniCrjMqBbbtt3XK1C98zCzhQyyJ4ZI5EYYCRkQjWwtjJXQ?=
 =?us-ascii?Q?q6grr/jCmdlgSB+fkRHxmKIY3sQouDZUfx7HpMyxaEN4sdjSE239WfyKi+ta?=
 =?us-ascii?Q?Gqtry9nd7Ja10y4PPSJyNAhzIOMzwkc7sGkkh927/R5dJMt8iVv/HC2mgdUw?=
 =?us-ascii?Q?rYOl2Xi66BjXvB/zFytRJIBE8dTfpGqfegzv95iemwL5aU7hirNGXqtPesE4?=
 =?us-ascii?Q?QSWfTSdODZYXNwUxvuOhCNjcF5L6TfMsoD6aV+iyawwUQrLpMcXO+jVOjE3E?=
 =?us-ascii?Q?Zgkea94Dzl45/9FwxTVqBq+kdIGeD4BYKFDt5LR0qEc460173kbYfpKFxBHJ?=
 =?us-ascii?Q?i2Rb6ohc3BoI77L6ZQ9mVMxS7Lkc3DszbwBkjK41o7rFmZQ5rXr0ELgbptbx?=
 =?us-ascii?Q?NB0DcRiZBdJkXZ9mvroHHuPDQLKtWBJTC/R6u7nSG7EQf/XVuU8FzHxcMzVv?=
 =?us-ascii?Q?VsIk8b7pLo8ihnNvjPgFQ3zWeW7GL9HvETCwnehfmJ3pyo2mEv6ne4d0jntC?=
 =?us-ascii?Q?A5Oz7f7SiFBFleSUZvjq2FdMP8uQMuwC73Di9/QpHKOUmVFQR2+gAg/IBY0i?=
 =?us-ascii?Q?ubtjHvsm+5AxzMBo2z/3OLYwAsY6Xg94ucbsB++tizslPy/zQfqAhaq2ML1U?=
 =?us-ascii?Q?2u1u6Vh0nz93jrYIBqJpGCJye/+NU/VnRHDabmTbLyx9wjUTnUmvyPK40VCb?=
 =?us-ascii?Q?auYFlUrt+IkJplMnKm/98YYuHsYEPzdMn4f3FV8iw2SVExJbET3/kyxp5lPZ?=
 =?us-ascii?Q?Hh1ANo2dxeC7hXB/V+8altv64ME8m4ZY6KegouNoc6ZToXNn?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5152.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 030a6a30-bc1d-433d-8102-08df511ba0de
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:58:41.4703 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nxFnTXEG/qz4ILij9kpQii8Nf19QpSNoJMywF6oC++X+Gw36fBvfprVdMHjWnYS8XVLQ10cIccwimbg5y/QPSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8051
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Gent Ping @timur.kristof@gmail.com and @Deucher, Alexander , could you help=
 to review the series?

> -----Original Message-----
> From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of Jesse
> Zhang
> Sent: Thursday, November 26, 2026 5:34 PM
> To: amd-gfx@lists.freedesktop.org
> Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian
> <Christian.Koenig@amd.com>; Lazar, Lijo <Lijo.Lazar@amd.com>;
> timur.kristof@gmail.com; Mario Sopena-Novales
> <Mario.Novales@amd.com>; Rastogi, Manu <Manu.Rastogi@amd.com>;
> Zhu, Jiongyu (Joey) <Jiongyu.Zhu@amd.com>; Zhang, Jesse(Jie)
> <Jesse.Zhang@amd.com>
> Subject: [PATCH v5 09/15] drm/amdgpu/gfx12: add a gfx engine soft reset
>
> Some hangs leave the gfx streaming engine of the CP front-end stuck, eg.
> waiting for packet data that never arrives. Neither a queue nor a pipe re=
set can
> stop it, so they end in a full GPU reset.
>
> Implement soft_reset_engine() for the graphics engine: halt PFP/ME, pulse
> GRBM_SOFT_RESET.SOFT_RESET_CPF/CPG with
> CP_SOFT_RESET_CNTL.GFX_ONLY_SOFT_RESET and GFX_HQD_REG_RESET,
> restart PFP/ME and map the kernel gfx queue again.
> MEC, MES and the compute queues keep running. The MES lock is held across
> the pulse, as MES fetches its queues through CPF, and the CP DMA is drain=
ed
> around it, as a request in flight leaves the ME busy. The hung PFP leaves=
 a
> VMID reset pending, which the CP must not be doing while it is reset and
> which survives the pulse: clear CP_VMID_RESET before the pulse and before
> PFP boots again.
>
> MES is suspended meanwhile, and the gfx user queues the reset clears are
> saved and restored around it. If the CP doesn't go idle, the reset fails =
and a full
> reset follows.
>
> v4: Implement soft_reset_engine() directly instead of a reset_engine gfx
>     callback (Timur).
> v5: Clear CP_VMID_RESET, before and after the pulse (Timur).
>     Don't restore CP_PFP_IB_CONTROL: RLC sets it again by itself (Timur).
>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c | 132
> +++++++++++++++++++++++++
>  1 file changed, 132 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> index 8ca8e3f8392d..69bdae805597 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
> @@ -3868,6 +3868,137 @@ static int gfx_v12_0_wait_for_idle(struct
> amdgpu_ip_block *ip_block)
>       return -ETIMEDOUT;
>  }
>
> +/* The CP DMA and the interfaces its memory requests go through */
> +#define GFX12_CP_STAT_MEM_BUSY       (CP_STAT__DMA_BUSY_MASK | \
> +                              CP_STAT__TCIU_BUSY_MASK | \
> +                              CP_STAT__RCIU_BUSY_MASK | \
> +                              CP_STAT__UTCL2IU_BUSY_MASK)
> +
> +/* Reset CPF/CPG, PFP/ME and the gfx HQDs, then boot PFP/ME again. */
> +static int gfx_v12_0_soft_reset_gfx_cp(struct amdgpu_device *adev) {
> +     u32 tmp, cntl, me_cntl;
> +     int i;
> +
> +     amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
> +     /* MES fetches its queues through CPF: keep it out of the reset. */
> +     amdgpu_mes_lock(&adev->mes);
> +
> +     me_cntl =3D RREG32_SOC15(GC, 0, regCP_ME_CNTL);
> +
> +     tmp =3D REG_SET_FIELD(me_cntl, CP_ME_CNTL, ME_HALT, 1);
> +     tmp =3D REG_SET_FIELD(tmp, CP_ME_CNTL, PFP_HALT, 1);
> +     WREG32_SOC15(GC, 0, regCP_ME_CNTL, tmp);
> +     udelay(50);
> +
> +     /* A CP DMA in flight during the reset leaves the ME busy after it.=
 */
> +     for (i =3D 0; i < adev->usec_timeout; i++) {
> +             if (!(RREG32_SOC15(GC, 0, regCP_STAT) &
> GFX12_CP_STAT_MEM_BUSY))
> +                     break;
> +             udelay(1);
> +     }
> +
> +     /* The CP must not be doing a VMID reset while it is being reset. *=
/
> +     WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
> +
> +     /* GFX_ONLY keeps compute and MES out; CPF alone leaves the
> stream stuck. */
> +     cntl =3D RREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL);
> +     tmp =3D REG_SET_FIELD(cntl, CP_SOFT_RESET_CNTL,
> GFX_ONLY_SOFT_RESET, 1);
> +     tmp =3D REG_SET_FIELD(tmp, CP_SOFT_RESET_CNTL,
> GFX_HQD_REG_RESET, 1);
> +     WREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL, tmp);
> +
> +     tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +     tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 1);
> +     tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 1);
> +     WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
> +     tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +     udelay(50);
> +     tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPF, 0);
> +     tmp =3D REG_SET_FIELD(tmp, GRBM_SOFT_RESET, SOFT_RESET_CPG, 0);
> +     WREG32_SOC15(GC, 0, regGRBM_SOFT_RESET, tmp);
> +     tmp =3D RREG32_SOC15(GC, 0, regGRBM_SOFT_RESET);
> +
> +     WREG32_SOC15(GC, 0, regCP_SOFT_RESET_CNTL, cntl);
> +
> +     /* The halted PFP stays busy: only wait for the memory requests. */
> +     for (i =3D 0; i < adev->usec_timeout; i++) {
> +             if (!(RREG32_SOC15(GC, 0, regCP_STAT) &
> GFX12_CP_STAT_MEM_BUSY))
> +                     break;
> +             udelay(1);
> +     }
> +     /* A VMID reset the hung PFP didn't handle survives the reset. */
> +     WREG32_SOC15(GC, 0, regCP_VMID_RESET, 0);
> +     amdgpu_mes_unlock(&adev->mes);
> +
> +     gfx_v12_0_set_pfp_ucode_start_addr(adev);
> +     gfx_v12_0_set_me_ucode_start_addr(adev);
> +     tmp =3D RREG32_SOC15(GC, 0, regCP_ME_CNTL);
> +     tmp =3D REG_SET_FIELD(tmp, CP_ME_CNTL, CE_HALT,
> +                         REG_GET_FIELD(me_cntl, CP_ME_CNTL, CE_HALT));
> +     WREG32_SOC15(GC, 0, regCP_ME_CNTL, tmp);
> +     amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
> +
> +     tmp =3D RREG32_SOC15(GC, 0, regCP_ME_CNTL);
> +     tmp =3D REG_SET_FIELD(tmp, CP_ME_CNTL, ME_HALT, 0);
> +     tmp =3D REG_SET_FIELD(tmp, CP_ME_CNTL, PFP_HALT, 0);
> +     WREG32_SOC15(GC, 0, regCP_ME_CNTL, tmp);
> +     for (i =3D 0; i < adev->usec_timeout; i++) {
> +             if (!RREG32_SOC15(GC, 0, regCP_STAT))
> +                     return 0;
> +             udelay(1);
> +     }
> +     return -ETIMEDOUT;
> +}
> +
> +static int gfx_v12_0_soft_reset_engine(struct amdgpu_ip_block *ip_block,
> +                                    enum amdgpu_ring_type ring_type, u32
> inst,
> +                                    struct amdgpu_usermode_queue
> *guilty_queue) {
> +     struct amdgpu_device *adev =3D ip_block->adev;
> +     int i, r;
> +
> +     if (ring_type !=3D AMDGPU_RING_TYPE_GFX || inst)
> +             return -EOPNOTSUPP;
> +
> +     mutex_lock(&adev->gfx.mec.reset_mutex);
> +     amdgpu_gfx_off_ctrl(adev, false);
> +
> +     /* A hung gfx stream can keep MES from suspending: reset anyway. */
> +     amdgpu_mes_suspend(adev, 0);
> +     amdgpu_userq_save_hqds(adev, AMDGPU_HW_IP_GFX);
> +
> +     r =3D gfx_v12_0_soft_reset_gfx_cp(adev);
> +     if (r) {
> +             dev_err(adev->dev, "gfx CP still busy after reset, CP_STAT
> 0x%08x\n",
> +                     RREG32_SOC15(GC, 0, regCP_STAT));
> +             goto fail;
> +     }
> +
> +     /* The reset cleared the HQD of the kernel gfx queue: map it again.=
 */
> +     r =3D amdgpu_gfx_disable_kgq(adev, 0);
> +     if (r)
> +             goto fail;
> +     for (i =3D 0; i < adev->gfx.num_gfx_rings; i++)
> +             amdgpu_gfx_mqd_reset_restore(&adev->gfx.gfx_ring[i]);
> +     r =3D amdgpu_gfx_enable_kgq(adev, 0);
> +     if (!r)
> +             r =3D gfx_v12_0_cp_gfx_start(adev);
> +     if (r)
> +             goto fail;
> +
> +     amdgpu_userq_restore_hqds(adev, AMDGPU_HW_IP_GFX,
> guilty_queue);
> +     r =3D amdgpu_mes_resume(adev, 0);
> +     goto out;
> +
> +fail:
> +     amdgpu_userq_clear_hqds(adev, AMDGPU_HW_IP_GFX);
> +     amdgpu_mes_resume(adev, 0);
> +out:
> +     amdgpu_gfx_off_ctrl(adev, true);
> +     mutex_unlock(&adev->gfx.mec.reset_mutex);
> +     return r;
> +}
> +
>  #define GFX12_HPD_QUEUE_STATE_CONNECTED_MIN  3
>  #define GFX12_HPD_QUEUE_STATE_CONNECTED_MAX  15
>
> @@ -5403,6 +5534,7 @@ static const struct amd_ip_funcs
> gfx_v12_0_ip_funcs =3D {
>       .suspend =3D gfx_v12_0_suspend,
>       .resume =3D gfx_v12_0_resume,
>       .wait_for_idle =3D gfx_v12_0_wait_for_idle,
> +     .soft_reset_engine =3D gfx_v12_0_soft_reset_engine,
>       .set_clockgating_state =3D gfx_v12_0_set_clockgating_state,
>       .set_powergating_state =3D gfx_v12_0_set_powergating_state,
>       .get_clockgating_state =3D gfx_v12_0_get_clockgating_state,
> --
> 2.50.1

