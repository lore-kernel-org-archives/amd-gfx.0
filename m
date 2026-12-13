Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D13E606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 19:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QqvX4fcc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECF5310E4DF;
	Sun, 13 Dec 2026 19:53:51 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013002.outbound.protection.outlook.com
 [40.93.196.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2D3B10E80C
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 19:53:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TLVL+esZoRYElPUl2Nu7Oi4Vo67b9SgKDXpxzYYvJ9Feo9ikrDEY1J545L9X+zQZuu3AXDCyWuBjhfb2PkJZA04+t3JLd0oLwpWDXOzBsaJb6LZOJyaMvWr8wzVPvKYn9m3Vs1aD/tmgn5/G7wTqY6+yBftqFZUbqkpk4/54wTYonOjSJa1b7KCKZkqxH2RgOYTUaHiaCrSK5FjfqSJ1tXvIHhuqTXePeb2yxiohIeWwxrhaC1/40UxeUKJdShv4RVqgF5gXKounY34JVkdkupzxpRT7In8ZvROVZzHxbwewGN/zCV2fb10j+nstc45ZSKTt+J0Hy7HhNW3XJEmx9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RSv1+YshZYgHyFqpmcc4K5KzUnK0lfNRAlUbSyjc1ng=;
 b=VRMWcYViTYSxO7WFlrR6RFZQvs3KDnmrf5v3O5B+O2zjBD1GKFZgvZDCe8IgbHgd5IAbJPtW+gX4CxzvskqhwTZXQ+zLLCcDpLCOB4kqk9PKVICWSjxZeKbqwTj2YMGDMs7g1TKm4vjgJxDygX+l+gSfRtJf1+6ihDYqji319HhxOunjQ6nqiIO/IRKL3fDSmzitzT6FH9MQVjI7xXj5fbBv2IdprZtBKiwNchaucsteo9/NVHYFoCeudoS9/iO4ofgS0Vp+BbS98sYB+HSxL6uJtamqzZxwmD0JnwDv0ZWjzhrcDcH7SCXqyEGq4lSnIDvRDsmSjAgkqHeGCBxfLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RSv1+YshZYgHyFqpmcc4K5KzUnK0lfNRAlUbSyjc1ng=;
 b=QqvX4fcc7hXqu6LMX2rrSmWrnVP6pdwvVvItvNYxZh2+3WW7kgKAA9fTO8K019knyX1wotPFSYf8NC5SSLwfjQDRUfrRsa3oI3c9J8qcI1UMA/ymqXfBT1FrjmBv1Mp1C0rfXzlKAr+Kayqxr934vh9dQH5/CiRaxeltuWdy1kU=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by SJ2PR12MB7822.namprd12.prod.outlook.com (2603:10b6:a03:4ca::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 19:53:40 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 19:53:40 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 1/9] drm/amd/pm: add NVE slice power control
Thread-Topic: [PATCH v4 1/9] drm/amd/pm: add NVE slice power control
Thread-Index: AQHdiZ3y8PmhERBEOke1+dA1IGAlNLda+hGAgABeO6A=
Date: Sun, 13 Dec 2026 19:53:40 +0000
Message-ID: <MN0PR12MB5978093B2D2506EB42325F5595512@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-2-ruijing.dong@amd.com>
 <sashiko-outbox-266820@kernel.org>
In-Reply-To: <sashiko-outbox-266820@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-13T19:11:33.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|SJ2PR12MB7822:EE_
x-ms-office365-filtering-correlation-id: 553c29c8-57ac-48fa-caeb-08df5952c8d3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: MHpLDkvf8c6Ky3g2JcMU8DRfQRL9I6mKxf6Qom1356NQTREfTuydE0qVv8/szAR+tJpEXwd98BYkkfqJhq8BxxaC51htCZazPcpSM/ZDXm/vSHiWpQE4FtGTtUs1snsqceCS1gfhRFOqtobnLaKMSBiW435Kzj+ARZH0BZGHlDYgzvhr3XxGymdrdUXt6OJ34NdTPMtWOrv42SiMTgV/ZxFvd8Q3HJ5kzqQMj8Gb9EOXF8PyhkbFZx4i3lNsSJEGJHse/xZHh6gE7a8PATZKt0QjIOhNmrk0+eEyaBC6/h2DbWwZWnuk4y9itVVWI88nSWJqb4kVSlDaFb5scfavhCffMV1NoRKSOxAKrADr7Z0vSWHk4OxgXXU18aOnJerqmoNkbuhLHP83+jIvrqcjv91omTyZ0Gr/EfjOzldRdzCHpC3Y35OvRjPNDWiPTCMJzZI22XzsE+qX6w/RLFXnllsk1nudBPuGlx5oHoEI2wie5/ghK86oswuIwpntJSysdyMtcxWBFlsjgTUDqo7zcDn/aQNpcZ1h6/GH6S6Y6Nb1sfJ8NbG32aJo+yOcSNKbQshgbObMedWjwuBGtqv8R71LtZbVkV6HfXCB0w2L9UczCu0xfvNHp5SgqdWFG2IDCeJTpeSf7V7/FeA+MAYUvj4fp7yLc1rty2p33J32lPk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?HmnR7M6tUYvvxrXJikolBLYe/7+u07Qp3kTjbmE5GzmbUkXQHvZJUcEvTLPk?=
 =?us-ascii?Q?YRaFcLv1ptzedUuH51CviAsRCdJaV5HLPjykLxe5NSAKYtRZVUQp7m8fEArH?=
 =?us-ascii?Q?0YHdym6hEWEIyk9KXHeQ/srBn6Q6a8Q9PoK+c4RC+LpQduhcxizDJz0py/Cb?=
 =?us-ascii?Q?z+Vwt5fH18Kmc5sxpx8OuJjehSZcGEjdjxAJm4257EfRafMA6K2aaSE+2CKn?=
 =?us-ascii?Q?fxr1NX2AyFCeubPobaKnZ5MNS3n5smneYDYyhQhNRXNOrjhQEdMkKEPFHcPo?=
 =?us-ascii?Q?SICTtalX63w9fkD3WylCd29ehh9zVGurNJXvTBHtRaLufzh1hQjDJPb1YKUa?=
 =?us-ascii?Q?KXQJU9rilePY29mjTHf1RBZezu4MsSB9LhOxTZnmEZrRdVwgd+IJwr+2yKvY?=
 =?us-ascii?Q?Zr9jYuQQs8EWEbPvPKUDAVuj+AUg5UchjDMf+SotkkxhsaIcQwc4LoZwPuyL?=
 =?us-ascii?Q?FTuYWvL9y6d4/xzLxm5Trtb5b0PJKXKreiFd3941gHxiVDxqf8w9nYy3qq0m?=
 =?us-ascii?Q?l4Zhl/vHlXyDhbaYEpEq66A8eU4g6dM9V1x9yheh+E7LYhC/40MTTUMM+vyD?=
 =?us-ascii?Q?D2yet5gthMO3boqraSwqoIqG2F6JdVrs+sVypnN6+CJSos+Z2wX005wDhJ6q?=
 =?us-ascii?Q?w54TdBUHCehN/kA8M6j94GiJL18ObyYQze4WCB3P9eiNN7KOQIhC76hfRcme?=
 =?us-ascii?Q?SlrpcyGG6eZgtjaTkcHESYll/h+U9731zRiVBOulIoEHk0iIqDCP/t2XR9Q6?=
 =?us-ascii?Q?dnoe51zNXDzWbVM/tdQ/OjUKJwRi5auOHPpBPVOa5fbvXR068Nwwdcij07lE?=
 =?us-ascii?Q?ieMqAvKV0nSmDCEcphL83l/nhf3zH0VViYmYH0WKMYUqFuP3fU1EDbs6wH9j?=
 =?us-ascii?Q?a7w2Pe15hicX4vYuIDcWKyTrPOmKrfkxZlTj359GKAIyhKSi3gdL3kiHwOkj?=
 =?us-ascii?Q?kPEvrNUQZSwW7SaRAzmJLd5WqRgXpjwhRDEUQyJLeL4HICVCSyb0ozZiCzjj?=
 =?us-ascii?Q?BhoXUDEUw/f3Yx771Xr2m+Y9n2Mj2UOGAZDZyC/CUn29Xb99MULQmKRaHAxm?=
 =?us-ascii?Q?QE85iruZGoCx9N6Q3i5g05R48AahU3vsZveCtvFdYMP2VdVIcnErie7/3pDM?=
 =?us-ascii?Q?yrhzttZpRDwGvYK6u1sXbykYKSFwYRn0Slr12DLamgm1rerhB2LvDJy8q84J?=
 =?us-ascii?Q?lceOsxlQ77uxv8zuP4ZAhvGFEb8ry5pSorbe0duBwRmUbJnt84MUrePh8h3h?=
 =?us-ascii?Q?EZAvJgdsEC4LD8a2bt0IUxxobW/CIboKYiazxjJUm4ozZeVKnkdf/JIV+F1s?=
 =?us-ascii?Q?nQZDOV1b4kyjqZrwJ2kpAMTQoad82K0ZxmD8u0HIlTnIApK8OlYHoQwW3nxh?=
 =?us-ascii?Q?RUoEyqZjmVYCyb39GBKCFSDnFb+GEbDgMAd5O4F9on0ZsIY1Vo9f8ZzUADqz?=
 =?us-ascii?Q?xRG2xHipcFu8pa0jbBI/RBAjCGGIz1C5fKrW6iYfj6HxocB4CUrhrlEYE/oi?=
 =?us-ascii?Q?qd23L3FjaOn5vH7Lv2Y5VMs1AZgpAXOcQVE/lAY4RMrrkh3lB18ynJsn5O3e?=
 =?us-ascii?Q?LSGk4SP7SucjN7DUdLErapuI9IgAULak5jCUpj5g3HpvBp2nKW2YoTni7kN/?=
 =?us-ascii?Q?1qBgHsnQEOBDA7kjZVRQWLJccdvKB9y4Nd1u7IKThsd9wpFvAkNYBFScXvoK?=
 =?us-ascii?Q?9dfoNOLX8MErgdgtaRQNf8q0b699BErJoQeY60/cQWUTXDxQ?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 553c29c8-57ac-48fa-caeb-08df5952c8d3
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 19:53:40.0903 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9t7wNdQl2GQ3DtR9CMY066SPaKgpYJACOY9quZolhMUR0l1CMvSVgJ36KtjlNMdJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7822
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

On Sun, 13 Dec 2026 13:34:17 +0000, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] drm/amd/pm: unlocked smu->nve_slices update in smu_resume()
>   races with sysfs

Pre-existing for all pp_dpm_* files: smu_resume() re-reads the whole DPM
clock table without pm.mutex, and sysfs only checks amdgpu_in_reset().
The NVE table is filled from that table at the same point.

> - [Low] drm/amd/pm: smu_nve_force_clk_levels() skips DPM_NVE check when
>   slice is off

The check could be done at write time, but this needs root, manual mode
and a PMFW with DPM_NVE disabled, and the turn-on warning reports it.
Leaving it as is.

> - [Low] drm/amd/pm: smu_nve_force_clk_levels() accepts mask 0 and
>   desyncs clk_mask

Same as the other force_clk_levels implementations (navi10_ppt.c,
smu_v13_0_0_ppt.c, smu_v14_0_2_ppt.c, ...), which also map mask 0 to
level 0, and smu_restore_dpm_user_profile() skips a zero mask for every
clock.

> - [Low] drm/amd/pm: smu_reset_nve_clk_limits() ignores NVE clock reset
>   errors

Intended. The level change is already done here, so we do not fail it for
this step.

> - [Low] drm/amd/pm: smu_nve_set_soft_freq() desyncs limits on partial
>   failure

Only after a PMFW message fails mid-way, and the write then fails. PMFW
resets the slice clocks at the next turn-on, and the idle gate turns the
slice off soon after the last job. The other clocks have no undo either.
Leaving it as is.

> - [Low] drm/amd/pm: smu_hw_fini() rolls back partial NVE slice turn-off

This needs PMFW to fail the base slice turn-off at teardown. The base
slice is then still on with or without the undo; the undo only turns
ENC/DEC back on. Leaving it as is.

> --
>
> commit 596a83c38ed441d9a33e1fa17a700dde04714f53
> Author: Ruijing Dong <ruijing.dong@amd.com>
>
> drm/amd/pm: add NVE slice power control
>
> This commit adds amdgpu_dpm_set_nve_slices() to turn the NVE clock slices
> (base, ENC, DEC) on and off, along with pp_dpm_nveclk1..3 sysfs attribute=
s
> and SMU 15.0 helpers to configure NVE soft clock limits.
>
> > diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/dr=
m/amd/pm/swsmu/amdgpu_smu.c
> > index e679b95a3bf37..22a38700df419 100644
> > --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> > +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
>
> [ ... ]
>
> > @@ -2245,6 +2248,12 @@ static int smu_hw_fini(struct amdgpu_ip_block *i=
p_block)
> >     if (!smu->pm_enabled)
> >             return 0;
> >
> > +   if (smu->nve_slices.on) {
> > +           dev_warn(adev->dev, "NVE slices 0x%x on at hw_fini\n",
> > +                    smu->nve_slices.on);
> > +           smu_set_nve_slices(smu, smu->nve_slices.on, false);
> > +   }
> > +
>
> [Severity: Low]
> Should smu_hw_fini() avoid triggering the split turn-off rollback in
> smu_set_nve_slices()?
>
> If a split turn-off backend turns off ENC/DEC and then fails to turn off
> the BASE slice, smu_set_nve_slices() powers ENC/DEC back on and reapplies
> cached soft clock limits right before smu_hw_fini() clears
> adev->pm.dpm_enabled and tears down the SMU.  During teardown, skipping
> the rollback would leave the already-disabled slices off.
>
> [ ... ]
>
> > @@ -2342,6 +2355,9 @@ static int smu_resume(struct amdgpu_ip_block *ip_=
block)
> >
> >     dev_info(adev->dev, "SMU is resuming...\n");
> >
> > +   if (!adev->in_s0ix)
> > +           smu->nve_slices.on =3D 0;
> > +
> >     ret =3D smu_start_smc_engine(smu);
>
> [Severity: Medium]
> Can smu_resume() race with concurrent pp_dpm_nveclk1..3 sysfs accesses on
> smu->nve_slices?
>
> struct smu_nve_slices is documented as protected by adev->pm.mutex, which
> sysfs handlers hold.  However, amdgpu_pm_dev_state_check() checks
> amdgpu_in_reset() without holding adev->reset_domain->sem, and during GPU
> reset smu_suspend() and smu_resume() access smu->nve_slices without takin=
g
> adev->pm.mutex:
>
> CPU0 (sysfs)                      CPU1 (GPU reset)
> amdgpu_set_pp_dpm_nveclk1()
>   amdgpu_pm_dev_state_check()
>   mutex_lock(&adev->pm.mutex)
>   smu_force_smuclk_levels()
>                                   amdgpu_device_gpu_recover()
>                                     smu_suspend()
>                                     ...
>                                     smu_resume()
>                                       smu->nve_slices.on =3D 0
>                                       smu_v15_0_init_nve_slices()
>                                         memset(table, 0, ...)
>                                         table->count =3D lvl[s]
>     smu_nve_force_clk_levels()
>       min_mhz =3D dpm_levels[].value  <-- reads 0 MHz (data race)
>                                         dpm_levels[j].value =3D ...
>
> Because smu_v15_0_init_nve_slices() zeros nve->table[i] in place and sets
> table->count before filling dpm_levels[j].value, a concurrent sysfs write
> can read 0 MHz levels and cache or send 0 MHz to PMFW, and a concurrent
> sysfs read can report torn 0 MHz entries.
>
> [ ... ]
>
> > @@ -2660,6 +2676,78 @@ static enum amd_dpm_forced_level smu_get_perform=
ance_level(void *handle)
> >     return smu_dpm_ctx->dpm_level;
> >  }
> >
> > +/* PMFW rejects a max below the current min. */
> > +static int smu_nve_set_soft_freq(struct smu_context *smu, int slice,
> > +                            uint32_t min_mhz, uint32_t max_mhz)
> > +{
> > +   const struct pptable_funcs *funcs =3D smu->ppt_funcs;
> > +   uint32_t lowest =3D smu->nve_slices.table[slice].dpm_levels[0].valu=
e;
> > +   int ret;
> > +
> > +   ret =3D funcs->set_nve_soft_min(smu, slice, lowest);
> > +   if (ret)
> > +           return ret;
> > +
> > +   ret =3D funcs->set_nve_soft_max(smu, slice, max_mhz);
> > +   if (ret || min_mhz =3D=3D lowest)
> > +           return ret;
> > +
> > +   return funcs->set_nve_soft_min(smu, slice, min_mhz);
> > +}
>
> [Severity: Low]
> Does a partial failure in smu_nve_set_soft_freq() leave PMFW limits out o=
f
> sync with nve->soft_max_mhz[]?
>
> If set_nve_soft_max() succeeds and the second set_nve_soft_min() fails,
> smu_nve_force_clk_levels() returns early without updating
> nve->soft_max_mhz[slice].  When soft_max_mhz[slice] was 0, PMFW remains
> clamped at max_mhz while smu_reset_nve_clk_limits() skips that slice on
> exiting manual DPM mode, leaving it clamped until the slice power-cycles.
>
> > +static int smu_nve_force_clk_levels(struct smu_context *smu,
> > +                               enum smu_clk_type clk_type, uint32_t ma=
sk)
> > +{
> > +   struct smu_nve_slices *nve =3D &smu->nve_slices;
> > +   int slice =3D smu_nve_clk_to_slice(nve, clk_type);
> > +   struct smu_dpm_table *dpm_table;
> > +   uint32_t min_level =3D mask ? (ffs(mask) - 1) : 0;
> > +   uint32_t max_level =3D mask ? (fls(mask) - 1) : 0;
>
> [Severity: Low]
> Should smu_nve_force_clk_levels() reject mask =3D=3D 0 with -EINVAL?
>
> Writing leading whitespace (for example " " or " 2") to pp_dpm_nveclk1..3
> passes amdgpu_read_mask() with *mask =3D=3D 0.  Mapping mask =3D=3D 0 to =
level 0
> silently pins the slice to level 0 in nve->soft_min_mhz/soft_max_mhz whil=
e
> smu_force_smuclk_levels() stores 0 in user_dpm_profile.clk_mask[clk_type]=
,
> leaving the saved profile out of sync with the cached NVE limits.
>
> [ ... ]
>
> > +   if (nve->on & BIT(slice)) {
> > +           ret =3D smu_nve_set_soft_freq(smu, slice, min_mhz, max_mhz)=
;
> > +           if (ret)
> > +                   return ret;
> > +   }
> > +
> > +   nve->soft_min_mhz[slice] =3D min_mhz;
> > +   nve->soft_max_mhz[slice] =3D max_mhz;
> > +
> > +   return 0;
> > +}
>
> [Severity: Low]
> Should SMU_FEATURE_DPM_NVE_BIT also be checked when the slice is powered
> off?
>
> Currently that check only runs inside smu_v15_0_set_nve_soft_min() and
> smu_v15_0_set_nve_soft_max().  When DPM_NVE is disabled in PMFW, writes t=
o
> pp_dpm_nveclk1..3 fail if the slice is active, but succeed and cache soft
> limits if the slice is powered off, causing smu_set_nve_slices() to log a
> warning on every later slice turn-on without clearing those limits.
>
> > +static void smu_reset_nve_clk_limits(struct smu_context *smu)
> > +{
> > +   struct smu_nve_slices *nve =3D &smu->nve_slices;
> > +   int i;
> > +
> > +   for (i =3D 0; i < SMU_NVE_NUM_SLICES; i++) {
> > +           if (!nve->soft_max_mhz[i])
> > +                   continue;
> > +           if (nve->table[i].count)
> > +                   smu_nve_force_clk_levels(smu, SMU_NVECLK1 + nve->sl=
ot[i],
> > +                                            GENMASK(nve->table[i].coun=
t - 1, 0));
> > +           nve->soft_min_mhz[i] =3D 0;
> > +           nve->soft_max_mhz[i] =3D 0;
> > +   }
> > +}
>
> [Severity: Low]
> Should smu_reset_nve_clk_limits() check or log errors from
> smu_nve_force_clk_levels()?
>
> If unclamping an active slice fails in PMFW (for instance SMU_RESP_CMD_FA=
IL,
> which smu_cmn does not log) when leaving manual DPM mode, the failure is
> completely silent while the slice stays clamped until it power-cycles, an=
d
> clearing soft_max_mhz[i] prevents later transitions from retrying.  Loggi=
ng
> a warning on failure as smu_set_nve_slices() does would at least surface =
it.
>
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261211183129.3936196=
-1-ruijing.dong@amd.com?part=3D1

Thanks,
Ruijing
