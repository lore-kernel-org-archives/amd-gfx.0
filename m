Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455A9606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 02:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZTR0xa+L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D93DB10E520;
	Tue,  8 Dec 2026 02:23:56 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010033.outbound.protection.outlook.com [52.101.201.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A169010E520
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 02:23:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y7NV0E64Rrf9HI9MfARkqlKisQrXsfGS9/0esIFC/oEiroM12tZqbaUJpulg/xNnrPfoMV2z18C58Kz6Yz76/5fLL8SQxIkllUlQ/PvQf5Lcgqk3j4duRLFI+byofStli3EPBhdtwoqvvfrsrw7p4GuNUlDLMB3JwZGaAnyc8/iiyc0R6bwcpT5ZC7hMDPmL9sJMvkg16tbaon2DHyEtmGaFMh+gQ/rM4f1QnjUhYJf6bVN3U3HsE/6HUV2y93VYvkoAsUTSehdjmCWBhK4pvs+J3Am061xj12ICjSCqWwjB6cAe/1B8IASwW5gbIi5Z+AiLeWuDo1TxcjX/5CEdsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ipxtRDZweGJ4nfAG1+r2w6vSS98IWNNODyo/r+dYR4U=;
 b=SAnwK5i2aJji2ruJkLDfIkYdwH4ScyLxS76jPp+0qmr9W+OrFJJpnvNXeCJei9O/9ZbEZbjsfGhDuYApktUw7pV28h9eojADW5vE2WAiTIQ7U9ZSnOc6BpHy6gKyID3xY93OwTKMYQvUqiTEEwVWzxJfkA/HjWh2k7lguxlFPkhMNRJHZNDdxu8GzErbJNiNC9H4MWH8U3/SpQugNLkGUo822M2EY9NTxtvUD+bW99jAdvYw7MtFkfShB+tvfRJpvKCPAd5CPBXtpjLvJsNM/aESXDmVQ9iwpzrYkP6ukbAQYQ3l+TbxuCmVty9YV+shhOgXVFr5xWjiS1OqaeHPxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ipxtRDZweGJ4nfAG1+r2w6vSS98IWNNODyo/r+dYR4U=;
 b=ZTR0xa+L8UZd4Fl/xvg4LAzG88nKaFUeac+Bf7/fIBYG5zA2Pid9ClSL0hu/DEiclRr3Vbq9eCuGIGhemcSWj8SniD88O9oEVm1/EOEb8D4NJ1HjjINzTdXH89xLjMq7gjUcS7laU6o2rcNyHUAgwceNTaO7fNmM+s+YKFlXqcg=
Received: from CY1PR12MB9699.namprd12.prod.outlook.com (2603:10b6:930:108::5)
 by IA1PR12MB6233.namprd12.prod.outlook.com (2603:10b6:208:3e7::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 02:23:45 +0000
Received: from CY1PR12MB9699.namprd12.prod.outlook.com
 ([fe80::e27c:fbef:402c:4440]) by CY1PR12MB9699.namprd12.prod.outlook.com
 ([fe80::e27c:fbef:402c:4440%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:23:45 +0000
From: "Wang, YuBiao (Ethan)" <YuBiao.Wang@amd.com>
To: "Wang, YuBiao (Ethan)" <YuBiao.Wang@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Koenig, Christian" <Christian.Koenig@amd.com>, "Lazar, Lijo"
 <Lijo.Lazar@amd.com>, "Skvortsov, Victor" <Victor.Skvortsov@amd.com>
Subject: RE: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the host
Thread-Topic: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the
 host
Thread-Index: AQHdgua2tKGokRYv90upJo6yHjrNmbdScGzg
Date: Tue, 8 Dec 2026 02:23:45 +0000
Message-ID: <CY1PR12MB9699BF19833C89F536299146E5562@CY1PR12MB9699.namprd12.prod.outlook.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
In-Reply-To: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-08T02:23:29.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY1PR12MB9699:EE_|IA1PR12MB6233:EE_
x-ms-office365-filtering-correlation-id: 34af2a36-54cf-458a-8760-08df54d2491e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|261021121427099003|261021123027099003|261022105027099003|56012099006|261009223027099003|261102123227099003|261026121527099003|261026140227099003|10067099003|261028144727099003|11063799006|18002099003|22082099003|38070700021;
x-microsoft-antispam-message-info: B3HHBXZKg0RtoJ8fSfULfC6EGrd5up+HovQbJPMbRHKtXR4UHIAb0z5WRYcxLhiKNS97qEaTehEAwsB5jAzpQzU5HcJjXjfGDMF+/QqPBMB0hJaRACz9GZWv7LXLUSTVrU/5VSCBQvGVxROIjFaC0js2fX76HU+5Ip72k7UQlvJ0XUird5gdqKe2e5csy7hc4i0crQqEgxZwAuTN5urhx4fpLFaICmKQTGmIFZgtCgiZr6tKMRIpQr53akbzLIcxqzrI1mB19u3onKYPBiNh99IvlRufLxcii0m3Zyycqpjf2Oq1IrYMRRgqMh+LRVl5U6F0IE5GtPnl/P0Uz8lXXra+OHafSPcKyYnDrENoSTKwQFfcvp+5uQQvQbF2Sl7sMBS99K1F58GSQ/6QgyoSfrzfM31YGBXDHENdH6Z6e/PoyjQUjQ5OtJ6F11b6unmRwmjRU0oN6IeHrTNAxhEV+skh+/n/1dHXMmZldl/fcQw8uYuCGHz8Dehmxn8e535gS9bKXyJoNBvwNhj4/Glt1D3hAc/H0PpRIDd5xA+W54Tqi5LYVGv0sqe1niMw58WlgWJqf++ivmG8Sc09gBn+YTy9bKy2dZ7M855dElW9Dh9+2md6SxPLa93/JmoWcKAnuuoXx9CpDYO6dkP2pXVSbn3388KSBP0eP7WdxkJZ2SzfrUViBctjgS0jtPOdvi4bIG7uYZiPMavCwcsG2KhNy4FKAxfJPQIzzjG4pbhy4Ng=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY1PR12MB9699.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(261021121427099003)(261021123027099003)(261022105027099003)(56012099006)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(10067099003)(261028144727099003)(11063799006)(18002099003)(22082099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?46opvjhN7bV8CF04aPblvuvUZlPZYV7//KvClm/xKL3wUH4KFMHjyYPxmPGE?=
 =?us-ascii?Q?esCd6GNIjjb7pbXK4hC58afe3ga2erlsbmQFsMWMeEMm5MAZaevsuXu7Outp?=
 =?us-ascii?Q?KA5fsVPX3eusc1V6ltGPKnlilteeQQSghfr6kBA6+LfNafC32kzjDvFv8y3t?=
 =?us-ascii?Q?oSTuAg18fOw+na1d3M/f2YKo+r79DaBS68MD2z6wb1CPqI1PdzvFgFX10BFt?=
 =?us-ascii?Q?vDeVcJriUI6tN1BknXT6m5xOV7rcnFPoIzmo7MyPYmzcBMl6yonTAzLo7QT4?=
 =?us-ascii?Q?3DXziyqAUzwcjlVEEkQxdc/+TuQabjcI1bO2iM+02zUg5X53a1GYHkY/N25Z?=
 =?us-ascii?Q?AbmIPLsPQTZDeGn0/Qoz/I4SiurTdSAOGqPa5w/NA1hmEfsH3G7ZYt+EveAY?=
 =?us-ascii?Q?D22LGPyMLBthKXeEtLYSKdR9skIhgyh7Svo2fOjVLEh4DMrBzLwg3tm5EUzR?=
 =?us-ascii?Q?9VvDDBjIhjWrgGI9CKsMKweG+UPrJKX4LoZqwXdUfruBXv7lV6Ou7UGrYHv/?=
 =?us-ascii?Q?YE8fv4ANtaDDjD9Z0D4KOM4Wpthz7bLlbDQH+4ht5CSCvwKyOm+imlDtOW/3?=
 =?us-ascii?Q?w6rk2BRBO6WxJSO7IAvNtESMTudAU2szaxgPBTi6h2EZQP2hg/sU+Ay7W1aH?=
 =?us-ascii?Q?BCbcKmYFsIZT3oLhpZU6x4ngKQvZG/3000Zij0A6nYb5LlJx8fHZsflimjTy?=
 =?us-ascii?Q?xl8e/qIll/ysRMiddeC9z4jPDAz7Rxuz6e8TtN/aAGZHOboSpGx6Cn6OnEFm?=
 =?us-ascii?Q?HsN0v9J4YvDbv4KM5XrJxOUDEBHgfxovdD0mZIcjV79e+wONVAh1ika8bErd?=
 =?us-ascii?Q?MdQUQZ6NrUtvzrpk0VFMEaVeXv/d/OBPbMlatL1G7oda1O6uyug5Jz/edhMs?=
 =?us-ascii?Q?dS9pBVIkp7GL88Zm2JbS0soAlhv7WTpg1X8L/TyQM407StmZOydCGown8ZqX?=
 =?us-ascii?Q?Bp7xqqJArjm+JpVJJdiPdQnGC/OPShfGPzARXQKda0e4Dgg9Whv+Kticu73D?=
 =?us-ascii?Q?zJYKe35aW+3+MNjo6JXN4F5aQ3cbOPSF9BxHuaImTOdrTuGVCcHdHk6d4t04?=
 =?us-ascii?Q?aImDQa3dmj/v0yHMCZV1SC1zE6zlyJvn4rs95PgTN74PS0/v3EoxZUpbVyq0?=
 =?us-ascii?Q?HwWMSfdsC0TSQaszUeUpHD30OEKlG5S7Uqn4FdnMaRKoK8uXFtKKTPEPt08s?=
 =?us-ascii?Q?waEy+nAIEJ/74K6F3UpOMo4L1T0knswBlbNWzqWOATRSOlOaKbi/FzQPUao4?=
 =?us-ascii?Q?R57PCiPb329FwefaBAEX2iezH4HhwkSDO3X+DqNQzd5qw6fxIvWUolvDez0e?=
 =?us-ascii?Q?wkomkpAA/ah+zccL5tbHbZ8AROH86QiJI17dFZfkMWgAkSUozZ7JQYfs0BxX?=
 =?us-ascii?Q?NX1uClJgjN7P88KwJ9/9G+On9MJTQIZVyI1+e30/5Ddq+KAM0kVZu/8aTtGM?=
 =?us-ascii?Q?MWeGSMRGZ/oj6xy5csb0jgVVFw8ydFyKSpkw+FJhVi7FJ6cpnIoW+hK37DgI?=
 =?us-ascii?Q?JxYUMFySDfMOFMn22rw6PpNHGyDIUU7kHPkf9kZp3GlntC8G1gtOyfjOy6gY?=
 =?us-ascii?Q?LHcgnR1rWhFquBu+8oZhGk+oh1uh6ZrURc1zAFVzU+IiGnpg4TxV4e44EQQi?=
 =?us-ascii?Q?i2NlQUQk4CD46Sc5S7n3N5AhapTSBqnwx1DZVcoeFzTeCjZEI821bnq1c2Tf?=
 =?us-ascii?Q?WS5iSBjwd7Lu1CTRnax7MNxWUmnot+jkcquNE+gpyadsqVC7?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9699.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34af2a36-54cf-458a-8760-08df54d2491e
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 02:23:45.6222 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R6kOhozJRSvQgrb7HNuYu/YAE+OLwpM+yqyg1UuA/QtpG8tZDjQPtDKdXO6KqQJr1yf9IaRBCIQRWOl5WfdAeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6233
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Gent ping on this review. Thanks.

-----Original Message-----
From: YuBiao Wang <YuBiao.Wang@amd.com>
Sent: Thursday, December 3, 2026 1:25 PM
To: amd-gfx@lists.freedesktop.org
Cc: Koenig, Christian <Christian.Koenig@amd.com>; Lazar, Lijo <Lijo.Lazar@a=
md.com>; Skvortsov, Victor <Victor.Skvortsov@amd.com>; Wang, YuBiao (Ethan)=
 <YuBiao.Wang@amd.com>
Subject: [PATCH] drm/amdgpu: Read nv mailbox payload before acking the host

The VF accepts a host message as soon as RCV_DW0 matches, without checking =
RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which time the host =
may have cleared the buffer, so multi-dword replies such as the CRIT_REGION=
_V3 size can be read as 0. Wait for RCV_MSG_VALID and snapshot DW0-DW3 befo=
re sending the ack.

Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 45 ++++++++++++++++-----------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/am=
dgpu/mxgpu_nv.c
index f6e99b07c074..3fa6212a2bf9 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -59,11 +59,14 @@ static enum idh_event xgpu_nv_mailbox_peek_msg(struct a=
mdgpu_device *adev)


 static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
-                                  enum idh_event event)
+                                  enum idh_event event, u32 *msg)
 {
        int r =3D 0;
        u32 reg;

+       if (!(RREG8(NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE) & 1))
+               return -ENOENT;
+
        reg =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW0);
        if (reg =3D=3D IDH_FAIL)
                r =3D -EINVAL;
@@ -72,6 +75,12 @@ static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device =
*adev,
        else if (reg !=3D event)
                return -ENOENT;

+       /* host clears the msg buffer once it sees the ack */
+       msg[0] =3D reg;
+       msg[1] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
+       msg[2] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
+       msg[3] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
+
        xgpu_nv_mailbox_send_ack(adev);

        return r;
@@ -123,7 +132,8 @@ static void xgpu_nv_set_unrecov_err(struct amdgpu_devic=
e *adev)
        dev_err(adev->dev, "VF is in an unrecoverable state. Runtime Servic=
es are halted.\n");  }

-static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event eve=
nt)
+static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event eve=
nt,
+                           u32 *msg)
 {
        int r;
        uint64_t timeout, now;
@@ -132,7 +142,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev,=
 enum idh_event event)
        timeout =3D now + NV_MAILBOX_POLL_MSG_TIMEDOUT;

        do {
-               r =3D xgpu_nv_mailbox_rcv_msg(adev, event);
+               r =3D xgpu_nv_mailbox_rcv_msg(adev, event, msg);
                if (!r) {
                        dev_dbg(adev->dev, "rcv_msg 0x%x after %llu ms\n",
                                        event, NV_MAILBOX_POLL_MSG_TIMEDOUT=
 - timeout + now); @@ -197,6 +207,7 @@ static int xgpu_nv_send_access_reque=
sts_with_param(struct amdgpu_device *adev,  {
        struct amdgpu_virt *virt =3D &adev->virt;
        int r =3D 0, retry =3D 1;
+       u32 msg[4] =3D {0};
        enum idh_event event =3D -1;

        mutex_lock(&virt->access_req_mutex);
@@ -249,7 +260,7 @@ static int xgpu_nv_send_access_requests_with_param(stru=
ct amdgpu_device *adev,
        }

        if (event !=3D -1) {
-               r =3D xgpu_nv_poll_msg(adev, event);
+               r =3D xgpu_nv_poll_msg(adev, event, msg);
                if (r) {
                        if (retry++ < 5)
                                goto send_request;
@@ -261,15 +272,15 @@ static int xgpu_nv_send_access_requests_with_param(st=
ruct amdgpu_device *adev,
                                adev->virt.xchg.req_init_data_ver =3D 0;
                } else {
                        if (req =3D=3D IDH_REQ_GPU_INIT_DATA) {
-                               switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_=
DW1)) {
+                               switch (msg[1]) {
                                case GPU_CRIT_REGION_V2:
                                        adev->virt.xchg.req_init_data_ver =
=3D GPU_CRIT_REGION_V2;
-                                       adev->virt.xchg.header.offset =3D R=
REG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
-                                       adev->virt.xchg.header.size_kb =3D =
RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
+                                       adev->virt.xchg.header.offset =3D m=
sg[2];
+                                       adev->virt.xchg.header.size_kb =3D =
msg[3];
                                        break;
                                case GPU_CRIT_REGION_V3:
                                        adev->virt.xchg.req_init_data_ver =
=3D GPU_CRIT_REGION_V3;
-                                       adev->virt.xchg.size =3D RREG32_NO_=
KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
+                                       adev->virt.xchg.size =3D msg[2];
                                        break;
                                default:
                                        adev->virt.xchg.req_init_data_ver =
=3D GPU_CRIT_REGION_V1; @@ -279,12 +290,10 @@ static int xgpu_nv_send_acces=
s_requests_with_param(struct amdgpu_device *adev,
                                }
                        }
                        if (req =3D=3D IDH_REQ_GPU_INIT_XCHG_REGION) {
-                               switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_=
DW1)) {
+                               switch (msg[1]) {
                                case GPU_CRIT_REGION_V3:
-                                       adev->virt.xchg.header.offset =3D
-                                               RREG32_NO_KIQ(mmMAILBOX_MSG=
BUF_RCV_DW2);
-                                       adev->virt.xchg.header.size_kb =3D
-                                               RREG32_NO_KIQ(mmMAILBOX_MSG=
BUF_RCV_DW3);
+                                       adev->virt.xchg.header.offset =3D m=
sg[2];
+                                       adev->virt.xchg.header.size_kb =3D =
msg[3];
                                        break;
                                default:
                                        break;
@@ -293,15 +302,13 @@ static int xgpu_nv_send_access_requests_with_param(st=
ruct amdgpu_device *adev,
                }

                /* Retrieve checksum from mailbox2 */
-               if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D IDH_RE=
Q_GPU_RESET_ACCESS) {
-                       adev->virt.xchg.checksum_key =3D
-                               RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
-               }
+               if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D IDH_RE=
Q_GPU_RESET_ACCESS)
+                       adev->virt.xchg.checksum_key =3D msg[2];

                /* Retrieve PTL response from mailbox */
                if (req =3D=3D IDH_REQ_PTL_UPDATE) {
-                       u32 dw1 =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1)=
;
-                       u32 dw2 =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2)=
;
+                       u32 dw1 =3D msg[1];
+                       u32 dw2 =3D msg[2];
                        u32 status =3D AMD_SRIOV_PTL_UNPACK_STATUS(dw1);

                        if (status =3D=3D AMD_SRIOV_RESP_UNSUPPORTED) {
--
2.34.1

