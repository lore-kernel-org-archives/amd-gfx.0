Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C09606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 06:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yqDyN5dj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 678C310EB9C;
	Wed,  9 Dec 2026 06:57:40 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2F2E10EB9C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 06:57:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ROTupol5lOCEh076Hl6U+22EQ/OA0ZorCYmSjIgMQu4+fwayxtR7mnMaAjqoiy/+BJrmAerikPXmOEILVrkron4ZvNZ08UihFYCILza9kIcfaBbbWWLnIGwP/D/pJKvVs/9DFZCYifA9cl6tM20ByDG7BhFoWkQU2QZVflGWCYjJxnskzmrJkwOWuA5CkUdom6fvcw3RX7uYh9+YgFzK92Y4Haw5uVvEPWNpmQwECw/pdZ/hvFU6vTpwYZIve/qstvacG3q1j0eQ0TmugeRjIpRDtU3VwEklwYaM/t2lmTUmvmXjiCCk8JYNRQZ2B3EQgladohgM6InIvNUZpvUe5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J7q0GCocJDX6aLu2SA+ej4OVwmlIKGcmTdkjWsr5JhY=;
 b=sD8rwpjD8+zysm+eBWQLNGgXvN3XXZB0vu0MnWyHeUX2tumw+jem7jX1Wb13Ktfl9dxjUGPjk8gDewC+gWcUM5wXqLS8+UjQ9NEuo7CjIHS8CXGsgksnDYJa4zGrE4vqsM1vhKV0i4IIOQIscGtHQ4D9BsGNMYBqlHUssgqliJ0QJCO4wTDzKONFws0P/SphPWgBNPBnG3XQUTUwcreVWtrEMHfu/HV/4iKau+x9xowP4m5D+qZFO2WxMAiI2xtZT4AUlFXd17/AYXBs12tj5+VKFAJitVAKVsm60af3Bkd4gccZttFyWOQrzTJxESMLdCR9DVMl0l0+8xmQgNQG2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J7q0GCocJDX6aLu2SA+ej4OVwmlIKGcmTdkjWsr5JhY=;
 b=yqDyN5djZHTKaGW44KyyiZB/A3NknWxCwOlUh4jvfOdWRWjoUj6qwOLdP7QuFv/sZ5sQAmXtp9alnHszcdTc/GYNmmMf57rkyHxWpktnj3oatnCv/E9BwhoT+9hJXAffBY3gDUtNQDy6Lm6riWQX88Jwm+H5YpvS9bpkHJ2D7UY=
Received: from DM4PR12MB5309.namprd12.prod.outlook.com (2603:10b6:5:390::17)
 by SN7PR12MB7204.namprd12.prod.outlook.com (2603:10b6:806:2ab::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 06:57:29 +0000
Received: from DM4PR12MB5309.namprd12.prod.outlook.com
 ([fe80::4fad:cbe1:a482:fefd]) by DM4PR12MB5309.namprd12.prod.outlook.com
 ([fe80::4fad:cbe1:a482:fefd%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 06:57:28 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: "Wang, YuBiao (Ethan)" <YuBiao.Wang@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, "Lazar,
 Lijo" <Lijo.Lazar@amd.com>
CC: "Koenig, Christian" <Christian.Koenig@amd.com>, "Skvortsov, Victor"
 <Victor.Skvortsov@amd.com>, "Wang, YuBiao (Ethan)" <YuBiao.Wang@amd.com>
Subject: RE: [PATCH v3] drm/amdgpu: Read nv mailbox payload before acking the
 host
Thread-Topic: [PATCH v3] drm/amdgpu: Read nv mailbox payload before acking the
 host
Thread-Index: AQHdh6bE4568vJKkRke4w3OuYSjDa7dURFFA
Date: Wed, 9 Dec 2026 06:57:28 +0000
Message-ID: <DM4PR12MB5309E866FCDF77C193E04DCD8F552@DM4PR12MB5309.namprd12.prod.outlook.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
 <20261209063002.3255021-1-YuBiao.Wang@amd.com>
In-Reply-To: <20261209063002.3255021-1-YuBiao.Wang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-09T06:52:08.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB5309:EE_|SN7PR12MB7204:EE_
x-ms-office365-filtering-correlation-id: 56c27709-dbbc-4bf1-f66b-08df55c1b08a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261028144727099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: 5IktPdJA2hz7Imx9uISLj9LgLjjY93Cfjo92ybvlWMWSO/UYSa3fEhNdELR7VyAz3mMP4rXJHyv+cdWqCpAJ+g3RGZC/m0SZcsv22ydNYL1e0fGvWujciJKIDteWzCoVh0qUFwRYBXaljQsNo7QNW7WjVchmIyeor6u2crMflrKfdEG5ZZI8636aDjXzt3oaLRCxIXDh+DylpQrToICzIn6ZmqZdMlVJZlR51nE/4gWdhd+jOu7K2sU4JAA0cWTRxDzwoLgsCEJQyzLfKiKNCz8AFTQHl02wVAGxtnSFWNe4rfPMpA3HhLZ3ykobm5/d2JR8zo68Owu/Pg4xpQ8Z8lqACWOM3Cp8vsJHhRLxhwuO4yQQzIGhLHgUj03QuFOGy+pbjxkYTDDHndOT4uhrPRT3QsP0ZPBf7iL98HE2iOlB5sN5gxumlFBOCNdSwGzWOF36pxocOrbh9R1UYGFVSHuzDsUOdSpzWww2CPb/2bj8QnhyRoyQdN7HYJRLrtj5LRJ6y6LUarYoWHORxwVQOG7gHU3mVt6mhi9u1iQDmlxSsbyH2tLNEix9d1KENFWl46VZxEvrTDOmWEvJeY0OD0R4brllKirifBbi22Ab1P9zHG/3UKTJ/2Otwzp5YaExsqAPi2SWO74aPPPDYFF64FU+KPqPCBJxwVI18uL4vIjiFoHYa1M046JZJGgC6BrgJwScywpF4nae3exqgxsQkWCJMn0zyKT1AEWBB19Dun8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5309.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?GYah6HK/h0SbIax3Cp8Tzr2jItuSIsyQOKJAcGfsSQUAlRSZRLXc7mpC1FrG?=
 =?us-ascii?Q?kJWdNY9VX6wmTW1HOaYB8wSZwS73oSyCm5YZhHjm2/qdfaiLpORZBIzFvG9N?=
 =?us-ascii?Q?bGuLPzf5eXiqSMh1Vj15a14JVCvfgZJLEC9IuokhClDCgfT3EGPSQ6d8lUSO?=
 =?us-ascii?Q?xAb8RiafNsSUGJp7RHS9sEIgA80F/9+nPaOwG9XTGkGbdUPJN+FVMzUOyXB8?=
 =?us-ascii?Q?qY8cmvnd145uew2rOZOblA4C+NGxxhk5G///jaYd0EXhffd3HNzSDLW83CzZ?=
 =?us-ascii?Q?PsieGEsXYPceDJmo9PHtC5itlicBr2bVqbNxQDeQLqHmjcdNYerNz2cYAuZl?=
 =?us-ascii?Q?XoM6jNo34pMQchc/g4m0mpaJni59Tu4wzwKmpFSl5ymI79W3CcW4xxO578Jy?=
 =?us-ascii?Q?HpAjzv9uZqgjv22g0E7cofWFKhtG3OYwxId/tpjn8w6ss9EEX1iaU1i2R9Km?=
 =?us-ascii?Q?MIetnX2Nxw+VS2+sqjMsHDuAnpvj6ioHCJUBI6zPiMa3x4q37/h5kkm9nNy9?=
 =?us-ascii?Q?PxyvV4rUWFrTVnsopM7k+q1WQ7pudOjNLy8jwXVc321XpfLbMQCC/iOCirBH?=
 =?us-ascii?Q?56D+/y5yVrI1NPSvf0oeTdyevoBia7T8tEQ+qpeQIUwz511t6lV7TNJJeBcT?=
 =?us-ascii?Q?FMCbmk/7rT6Uk7Kz6X1W570/Zp9eqIzC1qZkXcs/tbTtJq9o+tCqmXVptw9s?=
 =?us-ascii?Q?czxchfANawNepIaZOxAGr9xRnrL1G5sIc3lD9mT87bgT+y5QntMjaODjXXxU?=
 =?us-ascii?Q?xw5UarC21w82m7BVVv3jDfS993uRCQy3Qn3uC5EHARLeaGa0ZjtREDa3QVyo?=
 =?us-ascii?Q?bVY8YktsHoNUCH6v5lJCMCWw1hsrM1HEaR4JAB67n4wIcJvoX+A6iN6iQANR?=
 =?us-ascii?Q?H69Ls8T6ipRxjvBCHyT8YEeAuY0o0GXk8akmENXOyjBgPbC2rLJsu9+PEqlh?=
 =?us-ascii?Q?8KWpMbCtaGf+WczcGtQMEurDoiH3MdekQny3ecSyGpkrstzXmR64b/gdnZlf?=
 =?us-ascii?Q?s3/vwpx5o9sYAGF7Cq/5yYy1QZT7xskmlCJSR0W15b4NtqGcncERqxznPopl?=
 =?us-ascii?Q?7izUVHiY3ufwnUlH9guq6cz5PSzxIGVYmPVJCDqQJCuzQAaAGWUKx923nYFL?=
 =?us-ascii?Q?sObx5pAEoo7gcPdO39XO/lC3Z490QjHFsLaQwbhbyHimEEELWHrjpCXENmQU?=
 =?us-ascii?Q?Jwb+ci9bBv+M66IuvGctAMI6eBhUbCxvOfe+Q33Wi0IaapzG857kxa9l2v04?=
 =?us-ascii?Q?U9HaAIG3BT/H/2+vIVoT4mY0jJaNoZUpuI1hEBijtpS6Wbcf71PVkf9EmF0T?=
 =?us-ascii?Q?xtj1o0gso3/MqenPmWw8U3pGu7sLgO93QzgJwr+GWj+5E/1niikd1i4N8SA9?=
 =?us-ascii?Q?KkaSUDo+SEw0cOeYG9vDKmQE0V92rjDQpNuWjBFwUzzT5fCBvGAQXIAloyFn?=
 =?us-ascii?Q?6xpt7+WxmbZK2uvMrBQeo2qDw21S6wiUfKG6+WXqloPf2041H3wlUpn1wzfh?=
 =?us-ascii?Q?lhvc8daud3WBfGuY42FVdwDOvi+o/uLBGFcdn+FNTqDkpYzKuyq7aYDnhvXI?=
 =?us-ascii?Q?DUSp9nVNLgEcgqfrrlzgN/CDrjfYjWusbYG8ur9uCwNH/UowsX4TYPrw46Dr?=
 =?us-ascii?Q?hUfzNIh6W6iQHnldSc0OQLVYQHWKOniKXDxkQt89UhKozdbj7RQHihA17iZo?=
 =?us-ascii?Q?53epCgip3bHlAi4EjvbH5MT7TyWtQx0p3tt339IQjYBgc7lT?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5309.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56c27709-dbbc-4bf1-f66b-08df55c1b08a
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 06:57:28.8159 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Yr/fH9E+ONodtobIRxZpvZKEM90KnCgXLkKQlrurSeAznvrG5tWQ6JdMbKL/DKZe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7204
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

Reviewed-by: Emily Deng <Emily.Deng@amd.com>

Emily Deng
Best Wishes



>-----Original Message-----
>From: YuBiao Wang <YuBiao.Wang@amd.com>
>Sent: Wednesday, December 9, 2026 2:30 PM
>To: amd-gfx@lists.freedesktop.org; Deng, Emily <Emily.Deng@amd.com>; Lazar=
, Lijo
><Lijo.Lazar@amd.com>
>Cc: Koenig, Christian <Christian.Koenig@amd.com>; Skvortsov, Victor
><Victor.Skvortsov@amd.com>; Wang, YuBiao (Ethan) <YuBiao.Wang@amd.com>
>Subject: [PATCH v3] drm/amdgpu: Read nv mailbox payload before acking the =
host
>
>The VF accepts a host message as soon as RCV_DW0 matches, without checking
>RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which time the host
>may have cleared the buffer, so multi-dword replies such as the CRIT_REGIO=
N_V3
>size can be read as 0. Wait for RCV_MSG_VALID and snapshot DW0-DW3 before
>sending the ack.
>
>Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
>---
>v3: drop the dw1/dw2 locals in the PTL path
>v2: add NV_MAILBOX_RCV_MSG_VALID define for the RCV_MSG_VALID bit (Lijo,
>Emily)
>
> drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 51 +++++++++++++++------------
>drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h |  1 +
> 2 files changed, 29 insertions(+), 23 deletions(-)
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>index f6e99b07c074..9aff187acad3 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>@@ -59,11 +59,14 @@ static enum idh_event xgpu_nv_mailbox_peek_msg(struct
>amdgpu_device *adev)
>
>
> static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
>-                                 enum idh_event event)
>+                                 enum idh_event event, u32 *msg)
> {
>       int r =3D 0;
>       u32 reg;
>
>+      if (!(RREG8(NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE) &
>NV_MAILBOX_RCV_MSG_VALID))
>+              return -ENOENT;
>+
>       reg =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW0);
>       if (reg =3D=3D IDH_FAIL)
>               r =3D -EINVAL;
>@@ -72,6 +75,12 @@ static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device
>*adev,
>       else if (reg !=3D event)
>               return -ENOENT;
>
>+      /* host clears the msg buffer once it sees the ack */
>+      msg[0] =3D reg;
>+      msg[1] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
>+      msg[2] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>+      msg[3] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
>+
>       xgpu_nv_mailbox_send_ack(adev);
>
>       return r;
>@@ -123,7 +132,8 @@ static void xgpu_nv_set_unrecov_err(struct amdgpu_devi=
ce
>*adev)
>       dev_err(adev->dev, "VF is in an unrecoverable state. Runtime Servic=
es are
>halted.\n");  }
>
>-static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event ev=
ent)
>+static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event ev=
ent,
>+                          u32 *msg)
> {
>       int r;
>       uint64_t timeout, now;
>@@ -132,7 +142,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev=
,
>enum idh_event event)
>       timeout =3D now + NV_MAILBOX_POLL_MSG_TIMEDOUT;
>
>       do {
>-              r =3D xgpu_nv_mailbox_rcv_msg(adev, event);
>+              r =3D xgpu_nv_mailbox_rcv_msg(adev, event, msg);
>               if (!r) {
>                       dev_dbg(adev->dev, "rcv_msg 0x%x after %llu ms\n",
>                                       event, NV_MAILBOX_POLL_MSG_TIMEDOUT
>- timeout + now); @@ -197,6 +207,7 @@ static int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,  {
>       struct amdgpu_virt *virt =3D &adev->virt;
>       int r =3D 0, retry =3D 1;
>+      u32 msg[4] =3D {0};
>       enum idh_event event =3D -1;
>
>       mutex_lock(&virt->access_req_mutex);
>@@ -249,7 +260,7 @@ static int xgpu_nv_send_access_requests_with_param(str=
uct
>amdgpu_device *adev,
>       }
>
>       if (event !=3D -1) {
>-              r =3D xgpu_nv_poll_msg(adev, event);
>+              r =3D xgpu_nv_poll_msg(adev, event, msg);
>               if (r) {
>                       if (retry++ < 5)
>                               goto send_request;
>@@ -261,15 +272,15 @@ static int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
>                               adev->virt.xchg.req_init_data_ver =3D 0;
>               } else {
>                       if (req =3D=3D IDH_REQ_GPU_INIT_DATA) {
>-                              switch
>(RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1)) {
>+                              switch (msg[1]) {
>                               case GPU_CRIT_REGION_V2:
>                                       adev->virt.xchg.req_init_data_ver =
=3D
>GPU_CRIT_REGION_V2;
>-                                      adev->virt.xchg.header.offset =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>-                                      adev->virt.xchg.header.size_kb =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
>+                                      adev->virt.xchg.header.offset =3D m=
sg[2];
>+                                      adev->virt.xchg.header.size_kb =3D =
msg[3];
>                                       break;
>                               case GPU_CRIT_REGION_V3:
>                                       adev->virt.xchg.req_init_data_ver =
=3D
>GPU_CRIT_REGION_V3;
>-                                      adev->virt.xchg.size =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>+                                      adev->virt.xchg.size =3D msg[2];
>                                       break;
>                               default:
>                                       adev->virt.xchg.req_init_data_ver =
=3D
>GPU_CRIT_REGION_V1; @@ -279,12 +290,10 @@ static int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
>                               }
>                       }
>                       if (req =3D=3D IDH_REQ_GPU_INIT_XCHG_REGION) {
>-                              switch
>(RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1)) {
>+                              switch (msg[1]) {
>                               case GPU_CRIT_REGION_V3:
>-                                      adev->virt.xchg.header.offset =3D
>-
>       RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>-                                      adev->virt.xchg.header.size_kb =3D
>-
>       RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
>+                                      adev->virt.xchg.header.offset =3D m=
sg[2];
>+                                      adev->virt.xchg.header.size_kb =3D =
msg[3];
>                                       break;
>                               default:
>                                       break;
>@@ -293,25 +302,21 @@ static int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
>               }
>
>               /* Retrieve checksum from mailbox2 */
>-              if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D
>IDH_REQ_GPU_RESET_ACCESS) {
>-                      adev->virt.xchg.checksum_key =3D
>-
>       RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>-              }
>+              if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D
>IDH_REQ_GPU_RESET_ACCESS)
>+                      adev->virt.xchg.checksum_key =3D msg[2];
>
>               /* Retrieve PTL response from mailbox */
>               if (req =3D=3D IDH_REQ_PTL_UPDATE) {
>-                      u32 dw1 =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
>-                      u32 dw2 =3D
>RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
>-                      u32 status =3D AMD_SRIOV_PTL_UNPACK_STATUS(dw1);
>+                      u32 status =3D AMD_SRIOV_PTL_UNPACK_STATUS(msg[1]);
>
>                       if (status =3D=3D AMD_SRIOV_RESP_UNSUPPORTED) {
>                               r =3D -EOPNOTSUPP;
>                       } else if (status =3D=3D AMD_SRIOV_RESP_FAIL) {
>                               r =3D -EIO;
>                       } else {
>-                              adev->virt.ptl_state =3D
>AMD_SRIOV_PTL_UNPACK_STATE(dw1);
>-                              adev->virt.ptl_pref_format1 =3D
>AMD_SRIOV_PTL_UNPACK_FMT1(dw2);
>-                              adev->virt.ptl_pref_format2 =3D
>AMD_SRIOV_PTL_UNPACK_FMT2(dw2);
>+                              adev->virt.ptl_state =3D
>AMD_SRIOV_PTL_UNPACK_STATE(msg[1]);
>+                              adev->virt.ptl_pref_format1 =3D
>AMD_SRIOV_PTL_UNPACK_FMT1(msg[2]);
>+                              adev->virt.ptl_pref_format2 =3D
>AMD_SRIOV_PTL_UNPACK_FMT2(msg[2]);
>                       }
>               }
>       }
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
>index 39a0284c3c9c..601a062382d0 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
>@@ -86,6 +86,7 @@ void xgpu_nv_mailbox_put_irq(struct amdgpu_device *adev)=
;
>
> #define NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE (mmMAILBOX_CONTROL
>* 4)  #define NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE
>(NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE + 1)
>+#define NV_MAILBOX_RCV_MSG_VALID BIT(0)
>
> #define mmMAILBOX_MSGBUF_TRN_DW0 0xE56
> #define mmMAILBOX_MSGBUF_TRN_DW1 0xE57
>--
>2.34.1

