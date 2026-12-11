Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1466606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 16:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b/9nn5Nb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55E6810E9D8;
	Fri, 11 Dec 2026 16:03:30 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012009.outbound.protection.outlook.com
 [40.107.200.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B2B110E9D8
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:03:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YJsWmWaZW9SYxKijyNLSw+vtyul1e6k8cZDTYLo7d0GG9tyy3DIC6fzEq91sXQEcarsTN5Bh7zj3I3E1wnATN3jg/QfLAq3QkDLH2XKvlBGLUqej8iz0hjN1eq8BAp482qGP2oOQjFd0DQyjQ0EKj+6D81qyA/YhGYysekZhNKjRemRWXJdVjLLybb1pGXJaN43VeTmmNQPnVAjeYOsPRwhcIp9eQV17ebmhF6R+KTvy6aElHBUwgtDPulKALhqR0Yrgp7C4nmlAELh791bnyR5lClHaEasFA62hrrx3MzqlY5ke3JC2MqjJ5dAGSmDUEmlRuM06w/m7vu9XUhhI9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FQU5/bBxT/dXbncpWymuY1JJPlq5+OjkIb+wGYB8174=;
 b=BzmWaxlqtMZ7K0UnPgilBF6DXr5jc2m79MPjhv+S9ORCoMxXzkMs2avxGcWcPpKXxptInAdwGdr0a7U8tB5elSEo1L7SlH7e9RTzTrEZs9vfipIE0840nQB2eY7952HbU+S935dV/WxVnqByFu2sQQU24noTnlEANN3nGtjzZImxH/p+Uu7avTB0xJGdAQHyQCADkKf+nhKbJxvvKTNYNvKxVDxPbBZx/T4HEkAg0KdlCrgQd+3m3FD09h2kx8nIABwox+13r7bWgnug038yJ5Igy7qinPAOiHVteJaEhNXkjkWFQc8dnlly1NYyGQn4YRK8CnInvl3YFPN+vDO8Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FQU5/bBxT/dXbncpWymuY1JJPlq5+OjkIb+wGYB8174=;
 b=b/9nn5NbOypSdhF9YOvLGWVccmHfAs99NxReF5ZerOwFEaPNuHGCfqzTATirA8oG9ZitMFTW08A9DN/yVLzRBh/ppV18IMjB2yIgfiJnrIzdbri7STCHcAjRGwCjv9HjyjPzC0HD9BLn1KJDXY/L+azmI2m9Vrq1i4ZomYg3rhw=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by PH7PR12MB6418.namprd12.prod.outlook.com (2603:10b6:510:1fe::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:03:02 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 16:03:02 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3 8/9] drm/amdgpu: add NVE queue types and context support
Thread-Topic: [PATCH v3 8/9] drm/amdgpu: add NVE queue types and context
 support
Thread-Index: AQHdiNvR9jHSV9j+9EmpKyAr3Rzq17dWq9qAgAFTsbo=
Date: Fri, 11 Dec 2026 16:03:02 +0000
Message-ID: <MN0PR12MB5978D291D0BB68AD24FC917895532@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-9-ruijing.dong@amd.com>
 <sashiko-outbox-261950@kernel.org>
In-Reply-To: <sashiko-outbox-261950@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|PH7PR12MB6418:EE_
x-ms-office365-filtering-correlation-id: fbca26c0-af6a-4e45-a082-08df57a03c16
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|22082099003|261022075727099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|11063799006|4143699003|6133799003|13003099007|8096899003;
x-microsoft-antispam-message-info: eM/mdoJ2ljAUBFT4FwfxfoYkVRHwP5BWgz49TwCOWAbR7qoiY9fdPEx/2HrR6FWTfxpKYnCg4qFELxCqtFp8l1PfulEJs+ROW5pyk2pDzUpMHqTnjoWyKcxBpJLztWK4Ya2GIAFbFiFEyOgG14WqEFPcoGNl9TiVJXhk/41ldzVPZlSbBaKGjgG/Zxv9qrTQQxWJQ/5YLBqcdLftc3YcN6sEZM6fw/PigsjjGMgdbtb2ZVb9JOW2n754/cz9pAP0EOckadmpAq/xi2oGw7Ctb5sO9H2ax2oLlgJzDNW1coDulBDNQuX5Giz0+TUH9bkTatYYQsd3swlpHO9N0ZA+DydCc/PGZRarVeNKTwnsjn7H7psy61f2Wf9MwiddmaPc+nVeq+b6VoLqzmlT90yQWKzsGFzEbCv5ciCxvk0yT42dEANuvpknP6nklfW1/vH5qQzWNELaaxI5F2nFw/LJM+w2dOFiKk6rs+UG8djF+gdEqYB2930j3vilBCymBpIisRLC5IsRaAELYMVOBpyqUdwAjlqKiDRMbs+gl0n+a1kAH71815IsAYf/bU0E+4gP0aSHzHJWzYWcsfIBGqcoEiSovfOEW/P0fL3Q8e21V70oiId87ysO3dCq9nb5NrpEtYxLmXRRJaIdcu7J+43rnYtHFr51R8mBpVJX8wFuRc4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(22082099003)(261022075727099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(13003099007)(8096899003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vAMhmvgUdpELxGPSZgBX1zz8ID+SOTtRIxi0ftVCYpY2NPFpUPIhZAg5a5w0?=
 =?us-ascii?Q?7mj2sfpUy/jd2ChETHhxmVTm6MfnzgNBK2Ng247YDzkAgtLd9im8nHWD+5JD?=
 =?us-ascii?Q?AxbZCb35sELngz8pmyWVGsVJT8+D2ZXImrWoUReDBitXul/2rAleWouZ0isW?=
 =?us-ascii?Q?yVh4KogWJhNzxkHA0rNUNHZ/ciXPy4G82uQaiVJXlkzK/seuwXBHRDATheel?=
 =?us-ascii?Q?v8zRbBZXUXFrU3yzKGkXFJJ0kyOlOvr1cCTg8jALXHfGjGdKUK1l4FnecfVB?=
 =?us-ascii?Q?U6Le5kaLsvZE/JHsQ83kdFsWxoePbgZeuZTYhPf6ucyuSlcD0ctakPP5fx9h?=
 =?us-ascii?Q?254jxuvfm/7OJBySU5nrHfuHoQ9cD/Zhwpm+MXf0PAITCy8sSv4QtSOCcj/d?=
 =?us-ascii?Q?AfCrei29fGHYD9rE8dNji9+jcKXkpE57J6znnqeZKkCMJpRsE1OmWqI/bR+2?=
 =?us-ascii?Q?+FP0ec0wq9EoE3zUcJb1GCAKM9Gs0lk/cKkB5em80KDU2wJJoJtan8b5dxNG?=
 =?us-ascii?Q?GCk06d6mGhivCFp2MbE9g8zBegjp/0d9gX/fgoPRWi5U8QgWVh1cpmjLbohU?=
 =?us-ascii?Q?BmDSKYuwEpIPy5eKUGdLcmIhtfP/fdoo5uCvYuXIlZM5GpTgFVLzlLKdL+vZ?=
 =?us-ascii?Q?GHF3VGLjFHZBQShbKRt4KX1K7D0P388lpVZb5dulPWytiiBMNVDd/v76ICbv?=
 =?us-ascii?Q?vcm++7LT2NTK/GzFKQaqlRYz6eD6gCZEE7++Ip+dhVZy8PizsFYIKZnziOX7?=
 =?us-ascii?Q?rqTJcnE/q90HVJngcorJvDxi1REPVF6P/oNeluOIztkT2ETWAe3Y8sQxt834?=
 =?us-ascii?Q?MHDGhPPMmZZ9MgYptcFKzWy+XWiLH5+BKO9UwEDH8xGukYpWZC/pFfx6flEf?=
 =?us-ascii?Q?vyALRuMQSOxBFvHDXXJzPKG8CFb5g6Y+wSJksHwIUvuhB+THW5UdUkqemQVI?=
 =?us-ascii?Q?mpa+eyh0bHf6ogRcKiY9vcXkZ3CxwFgIJl7UCbqrX79X18RHxItn7i8++MUI?=
 =?us-ascii?Q?Dkpz7c/GI7u7AJ+rG4qoB+RLylABRQ6TR4jlVKEdD4GF/wit3iWDakTK6mW/?=
 =?us-ascii?Q?mDaqJVGt010vrsrJvb9j5dJl+Cz819IZL3AhOUcS0/rZY9qwzTatxCLDC2K+?=
 =?us-ascii?Q?BOrqThjjOjrBAcFpMuARs3uf2ox6x5uJo4raYivjkR8jcHgbc3rg16X/bKun?=
 =?us-ascii?Q?ff16wz3ZgApOc48va51lMavM67eXkVSHbjGXBXnsS2d7pJQwUucaSMIYxA57?=
 =?us-ascii?Q?Pn4LvqxEbV43QlL8juAtary4a9OmGKrQO5MO2gxVoXUbJqdj4uQG5CQdciSG?=
 =?us-ascii?Q?M87GjGxya/scCBdFXo6G90u792IsB4gmhF1a/IW6lYITAPpdxJbFvAOuv665?=
 =?us-ascii?Q?L4TTlGNIVndzD816PyxSi3MC0PmSbLEX7fm2i9D6VmRK3UwewqgdnYI8H4IQ?=
 =?us-ascii?Q?beMwxLfhNpkE+hV4Xb1bAs8KQ65jleDqhYXYI3NY5pa0tq6NQt5jRGrD0NJf?=
 =?us-ascii?Q?gwCRPHWQk/fP7/gxn4gqkeiBFqtBiDyhkGJpOgj2R3hw2HrGLqumZScuqg3Z?=
 =?us-ascii?Q?H299S0Xh6eJHuYDzbRnI5o1MAR+TuTlBEf/YQ60HDjcqqopL6nICHDEQIcTL?=
 =?us-ascii?Q?SROf6pTicw61qKZLbJFvMEkNDIdX6VhaPRhhHMxenGY+Rj0mUYh066U8+vg+?=
 =?us-ascii?Q?iyaV/4nIINMsx1IQy/DbcRVDckkQlMynNlMjkHRCurpX6wR5?=
Content-Type: multipart/alternative;
 boundary="_000_MN0PR12MB5978D291D0BB68AD24FC917895532MN0PR12MB5978namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbca26c0-af6a-4e45-a082-08df57a03c16
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 16:03:02.4167 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ewojWYetBNA6TDhHSLuBtw/2qE5hzBWv+ZQTz3wMrXvBI8AaxjG0/Ke3o0TfYh+T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6418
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_MN0PR12MB5978D291D0BB68AD24FC917895532MN0PR12MB5978namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. Replies below.

> - [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer r=
ing submission

Same two cases as on patch 6. On the normal path only ring->wptr_old can
go stale, and no NVE path reads it. The other case needs a failed
power-on first; the failed job times out and the timeout reset rebuilds
the ring.

Thanks,
Ruijing
________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Thursday, 10 December 2026 19:43:53
To: Dong, Ruijing <Ruijing.Dong@amd.com>; amd-gfx@lists.freedesktop.org <am=
d-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 8/9] drm/amdgpu: add NVE queue types and context sup=
port

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer
  ring submission
--

commit 3ccb6d1396c290b0fb8288a2c079631c7fcef409
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE queue types and context support

This commit enables user-mode context entity creation for the NVE queue
types, adds their engine names to fdinfo, sets the per-engine ring IB
limit and scheduler submission depth, and wires up NVE ring reset
reporting.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..6d0f9d0a1975e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -44,6 +44,13 @@ const unsigned int amdgpu_ctx_num_entities[AMDGPU_HW_I=
P_NUM] =3D {
>        [AMDGPU_HW_IP_VCN_ENC]  =3D       1,
>        [AMDGPU_HW_IP_VCN_JPEG] =3D       1,
>        [AMDGPU_HW_IP_VPE]      =3D       1,
> +     [AMDGPU_HW_IP_NVE_DEC]  =3D       1,
> +     [AMDGPU_HW_IP_NVE_JPEG] =3D       1,
> +     [AMDGPU_HW_IP_NVE_ENC]  =3D       1,
> +     [AMDGPU_HW_IP_NVE_VPP]  =3D       1,
> +     [AMDGPU_HW_IP_NVE_AES_0]        =3D       1,
> +     [AMDGPU_HW_IP_NVE_AES_1]        =3D       1,
> +     [AMDGPU_HW_IP_NVE_VPP_ML]       =3D       1,
>  };

[Severity: Medium]
Can exposing concurrent NVE queues let nve_v0_5_cold_init() wipe an active
peer ring mid-submission?

Each NVE queue type runs on its own drm_gpu_scheduler worker without
cross-ring serialization.  When NVE is power-gated and a wake fails on
queue A, amdgpu_nve_ring_begin_use() drops vinst->reset_mutex and
returns void with vinst->cur_state still AMD_PG_STATE_GATE.

Because amdgpu_ring_alloc() still returns 0, queue A enters
amdgpu_ib_schedule() while a peer queue B can run nve_v0_5_cold_init()
and wipe every active queue's ring state:

CPU0 (queue A)                      CPU1 (queue B)
amdgpu_ring_alloc()
  amdgpu_nve_ring_begin_use()
    lock(reset_mutex)
    set_pg_state(UNGATE) fails
    unlock(reset_mutex)
  returns 0 (cur_state still GATE)
amdgpu_ib_schedule()
  emits frames, advances ring->wptr
                                    amdgpu_nve_ring_begin_use()
                                      lock(reset_mutex)
                                      nve_v0_5_cold_init()
                                        nve_v0_5_init_ring_ctx(qA)
                                          ring->wptr =3D 0  <-- wipes activ=
e
                                          amdgpu_ring_clear_ring()
  nve_v0_5_close_frame()
  nve_v0_5_ring_set_wptr()  <-- writes corrupt ring_ctx->wptr

Clearing rb_frame_start_wptr[qA], ring_ctx[qA], ring->wptr, and the ring
buffer mid-submission can trip WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW)
in nve_v0_5_close_frame().  Once queue B succeeds and queue A is added
or rung, the corrupted ring and wptr state can wedge or hang NVE.

Even on a successful concurrent wake from full power gate,
amdgpu_ring_alloc() reads ring->wptr and writes ring->wptr_old before
begin_use() acquires vinst->reset_mutex, racing with
nve_v0_5_init_ring_ctx() zeroing those fields across all active queues.

Serializing cold init against peer ring submission (or stopping peer
schedulers before nve_v0_5_cold_init() and letting begin_use() abort
submission on wake error) would avoid the concurrent wipe.

--
Sashiko AI review * https://sashiko.dev/#/patchset/20261210192156.2354487-1=
-ruijing.dong@amd.com?part=3D8

--_000_MN0PR12MB5978D291D0BB68AD24FC917895532MN0PR12MB5978namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}
o\:* {behavior:url(#default#VML);}
w\:* {behavior:url(#default#VML);}
.shape {behavior:url(#default#VML);}
</style><![endif]--><style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Aptos;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
span.EmailStyle19
	{mso-style-type:personal-compose;
	font-family:"Times New Roman",serif;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"blue" vlink=3D"purple" style=3D"word-wrap:brea=
k-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Thanks for the review. Replies below.<br>
<br>
&gt; - [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races pee=
r ring submission<br>
<br>
Same two cases as on patch 6. On the normal path only ring-&gt;wptr_old can=
<br>
go stale, and no NVE path reads it. The other case needs a failed<br>
power-on first; the failed job times out and the timeout reset rebuilds<br>
the ring.<br>
<br>
Thanks,<br>
Ruijing<o:p></o:p></p>
<div class=3D"MsoNormal" align=3D"center" style=3D"text-align:center">
<hr size=3D"2" width=3D"98%" align=3D"center">
</div>
<div id=3D"x_divRplyFwdMsg">
<p class=3D"MsoNormal"><b><span style=3D"font-size:11.0pt;font-family:&quot=
;Calibri&quot;,sans-serif;color:black">From:</span></b><span style=3D"font-=
size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:black"> sashik=
o-bot@kernel.org &lt;sashiko-bot@kernel.org&gt;<br>
<b>Sent:</b> Thursday, 10 December 2026 19:43:53<br>
<b>To:</b> Dong, Ruijing &lt;Ruijing.Dong@amd.com&gt;; amd-gfx@lists.freede=
sktop.org &lt;amd-gfx@lists.freedesktop.org&gt;<br>
<b>Subject:</b> Re: [PATCH v3 8/9] drm/amdgpu: add NVE queue types and cont=
ext support</span><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;<o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Thank you for your =
contribution! Sashiko AI review found 1 potential<br>
issue to consider:<br>
- [Medium] drm/amdgpu: NVE cold wake in nve_v0_5_cold_init() races peer<br>
&nbsp; ring submission<br>
--<br>
<br>
commit 3ccb6d1396c290b0fb8288a2c079631c7fcef409<br>
Author: Ruijing Dong &lt;ruijing.dong@amd.com&gt;<br>
<br>
drm/amdgpu: add NVE queue types and context support<br>
<br>
This commit enables user-mode context entity creation for the NVE queue<br>
types, adds their engine names to fdinfo, sets the per-engine ring IB<br>
limit and scheduler submission depth, and wires up NVE ring reset<br>
reporting.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_ctx.c<br>
&gt; index 2f03492336956..6d0f9d0a1975e 100644<br>
&gt; --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c<br>
&gt; @@ -44,6 +44,13 @@ const unsigned int amdgpu_ctx_num_entities[AMDGPU_H=
W_IP_NUM] =3D {<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_VCN_ENC]&nbsp;=
 =3D&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_VCN_JPEG] =3D&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_VPE]&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp; =3D&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_NVE_DEC]&nbsp; =3D&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_NVE_JPEG] =3D&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; 1,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_NVE_ENC]&nbsp; =3D&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_NVE_VPP]&nbsp; =3D&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_NVE_AES_0]&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; =3D&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_NVE_AES_1]&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; =3D&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [AMDGPU_HW_IP_NVE_VPP_ML]&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; =3D&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1,<br>
&gt;&nbsp; };<br>
<br>
[Severity: Medium]<br>
Can exposing concurrent NVE queues let nve_v0_5_cold_init() wipe an active<=
br>
peer ring mid-submission?<br>
<br>
Each NVE queue type runs on its own drm_gpu_scheduler worker without<br>
cross-ring serialization.&nbsp; When NVE is power-gated and a wake fails on=
<br>
queue A, amdgpu_nve_ring_begin_use() drops vinst-&gt;reset_mutex and<br>
returns void with vinst-&gt;cur_state still AMD_PG_STATE_GATE.<br>
<br>
Because amdgpu_ring_alloc() still returns 0, queue A enters<br>
amdgpu_ib_schedule() while a peer queue B can run nve_v0_5_cold_init()<br>
and wipe every active queue's ring state:<br>
<br>
CPU0 (queue A)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1 (que=
ue B)<br>
amdgpu_ring_alloc()<br>
&nbsp; amdgpu_nve_ring_begin_use()<br>
&nbsp;&nbsp;&nbsp; lock(reset_mutex)<br>
&nbsp;&nbsp;&nbsp; set_pg_state(UNGATE) fails<br>
&nbsp;&nbsp;&nbsp; unlock(reset_mutex)<br>
&nbsp; returns 0 (cur_state still GATE)<br>
amdgpu_ib_schedule()<br>
&nbsp; emits frames, advances ring-&gt;wptr<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_rin=
g_begin_use()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; lo=
ck(reset_mutex)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; nv=
e_v0_5_cold_init()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; nve_v0_5_init_ring_ctx(qA)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; ring-&gt;wptr =3D 0&nbsp; &lt;-- wipes active<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; amdgpu_ring_clear_ring()<br>
&nbsp; nve_v0_5_close_frame()<br>
&nbsp; nve_v0_5_ring_set_wptr()&nbsp; &lt;-- writes corrupt ring_ctx-&gt;wp=
tr<br>
<br>
Clearing rb_frame_start_wptr[qA], ring_ctx[qA], ring-&gt;wptr, and the ring=
<br>
buffer mid-submission can trip WARN_ON_ONCE(total_dw &gt; NVE_RB_ALIGN_DW)<=
br>
in nve_v0_5_close_frame().&nbsp; Once queue B succeeds and queue A is added=
<br>
or rung, the corrupted ring and wptr state can wedge or hang NVE.<br>
<br>
Even on a successful concurrent wake from full power gate,<br>
amdgpu_ring_alloc() reads ring-&gt;wptr and writes ring-&gt;wptr_old before=
<br>
begin_use() acquires vinst-&gt;reset_mutex, racing with<br>
nve_v0_5_init_ring_ctx() zeroing those fields across all active queues.<br>
<br>
Serializing cold init against peer ring submission (or stopping peer<br>
schedulers before nve_v0_5_cold_init() and letting begin_use() abort<br>
submission on wake error) would avoid the concurrent wipe.<br>
<br>
-- <br>
Sashiko AI review &middot; <a href=3D"https://sashiko.dev/#/patchset/202612=
10192156.2354487-1-ruijing.dong@amd.com?part=3D8">
https://sashiko.dev/#/patchset/20261210192156.2354487-1-ruijing.dong@amd.co=
m?part=3D8</a><o:p></o:p></span></p>
</div>
</body>
</html>

--_000_MN0PR12MB5978D291D0BB68AD24FC917895532MN0PR12MB5978namp_--
