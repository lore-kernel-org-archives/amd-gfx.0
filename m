Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3889E606A32F
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 09:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=quekERKB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D565D10E213;
	Wed,  9 Dec 2026 09:17:09 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013054.outbound.protection.outlook.com
 [40.107.201.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 299BF10E213
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:17:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=edQn4uIg83WSVMeroPr7x/GSIu8y8C91Ve7BximZBhFWAZFFwj1/MzOypKUbAPnKVO1bYCli9fB0EfYHxFAveNs3lOo6otIhPYKxTXgYpStSRCvHgnZhJD7wu8QLrRSD8JV0QvYTOqq+9E+XNamb/grlzxk3HGsDpJ7ishFQB1OqxHonA19UoQygmQsyD9lL6LUx//vB1lUlWit5aeOKYO4uThOFaMzg8dFHN4DxiXCdbslo6GITkM0D/mImFeEAh9hbrrrXmnFyZkYCD+ltp+8gOUvKeAYIJlieZQ932QK/PPmOrAwQgXSkS/j3nMU7IFcf4l9gUp7o6wUBur3RPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sh2uYsZ6eW1pAadnxPYo3n04XNY/exstZt/maSLr2Z0=;
 b=NdkoZI/1x8Fyyfxo6SBlBSxQItLgNILgzMtUMXY1GTjj3TRr9ZUqkNYQuLI4jTA3GXxmFgQ+rqwy211M3BLHQYQPrlmAgBW55x+6qrIwaKCV1RKS2gnD+qE6ZZj/vdMkuFLqg8y84YjKk+ZN0dOTyMqDh8Rp7c76dYSzZDYeGoUsGLIdLDwum5Q6qHVCgu+KC2e75P2qPHGwQ55LPpAE4PB4Dti1ZhiXr/XsYrWQMmGSapo5lWmENTOtTRcym8jwJt5PfpGMlJ95cvot45jJPnefSn5HbMpYjTQ7doKwHkiIRBxcO0eyZexzicXBtPguCiPUZQWBK+IfB9z5y/tJbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sh2uYsZ6eW1pAadnxPYo3n04XNY/exstZt/maSLr2Z0=;
 b=quekERKBX2aZNp9XVgJGjKNkpKqj+ITRhquY/fVUiZ+Hul68AtMlcGAF06+8Fl+OuWkns8oO0YPgiN2aocMSHxfPUe5qDEIXgRNlFR1nsLHf+f5PwEVCl5jIG3YFGgjT5JIo+lE1sg0UWexJ7MSPmFRYT8OrfFgackDQmife7r0=
Received: from BL1PR12MB5302.namprd12.prod.outlook.com (2603:10b6:208:31d::13)
 by MW6PR12MB9000.namprd12.prod.outlook.com (2603:10b6:303:24b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:17:00 +0000
Received: from BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029]) by BL1PR12MB5302.namprd12.prod.outlook.com
 ([fe80::8c78:e3cc:4ac2:d029%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 09:17:00 +0000
From: "Deng, Emily" <Emily.Deng@amd.com>
To: "Aitken, Will" <Will.Aitken@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Aitken, Will" <Will.Aitken@amd.com>
Subject: RE: [PATCH] Revert "drm/amdgpu: Abort guest trn during ras reset"
Thread-Topic: [PATCH] Revert "drm/amdgpu: Abort guest trn during ras reset"
Thread-Index: AQHdh1gIZOBIPrb1cEWJl1EXXrvZ+LdUbVvA
Date: Wed, 9 Dec 2026 09:17:00 +0000
Message-ID: <BL1PR12MB53027A2BEA6ACBF739A9277F8F552@BL1PR12MB5302.namprd12.prod.outlook.com>
References: <20261208210357.14118-1-will.aitken@amd.com>
In-Reply-To: <20261208210357.14118-1-will.aitken@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-09T09:16:50.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR12MB5302:EE_|MW6PR12MB9000:EE_
x-ms-office365-filtering-correlation-id: eeaaff1b-c887-4237-3844-08df55d52e56
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|260925022911599003|260925021911599003|260925021311599003|56012099006|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261102123227099003|261021123027099003|10067099003|261026121527099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: vrI5Atykg4PBoa/Y6LfQsHegCbQtWtuno2P+9IYFbEzZpgVk1lyRuVMQU+EO4ixp9idx8t0cWDAsTrGwd7hWeqs1H9tS/hijoCiZ1we/AO4d8K7JA6HZx3CsvArSuKbHMtREkXENAF3t8EpuhgdtQm5/kneQgeSmglo67OtXZtUo7gM9+Rs3RMjVEJS6HxyKdhNdC9FggXMew6FZxZ5kzjhQCDKwPWS14wwDdZgXWkNWHOvTJHl4CSVvXsZd05WHWUvfikJjBz33EuDfArLnDw3ZXjvr1wIbKGdJgGvXTlmbni2h2YehF2wk6Np4pPQ2TEy9QVRnsb87ZPnc5tARqtEwwV3JBnEQ7lsBFDCxU2BdviM5GvUU+TZJlP3tCPwCGDOohWEvVQpBksNzJsacQlILRMe+BdVPrxaDP0Vpl9f5ij17HeJF0lXe1FFw3/cZuDDhZ3JWno4Z0cIWH22mW4UaO6LNHrZN6D8iS8zj1zsRNZi3C5Z6mxWMwvpI3oe+Rrxhucu8OQLgc2yERlqPc4fiCp8+HBaMfRAl/ZFP30ld8k1Obp5JGFRq8QV5huyCXNyjnndHcwGkQZE/LM7bfnWqXu1K9VHrv9zMoFz7eAuatS8cgitTPBWO9ZQ5po5IPbAv/nW31KbTnhYSJtmRoCh9Ggabwfs+/4HLy4Z1/AXjDIwrxAQiURZ+Vhtv+7H6b1VNrexrWgJN5yNi2krMDg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5302.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261102123227099003)(261021123027099003)(10067099003)(261026121527099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?NSQnKBuZn2mlJpcGHEFzIkq7v7DCJnFRwzjLqnKkUYXwjygGYpR8hPe/CCTE?=
 =?us-ascii?Q?Eo+EdQKNlFATsNYLbP8jmjckW6+/+ou1FhlHXTz+v5KqjA353of6QSZg6NOJ?=
 =?us-ascii?Q?0o0JsPj2pIDLOj/+8VyLLrO2GGvH2yMdHphP/vyoLRp7fB3KypXG1pAn939o?=
 =?us-ascii?Q?OrrUvyG0ucUdxKR5tD6lo18iZsRr/ti2L1M78muD9bEL6r2fj/Yl2gWXmeQ1?=
 =?us-ascii?Q?jwzrTfruNI9qqrMuzN2HFhyZFC2cvYBkenwpeddTYraCE0YJn79XY869fZ9f?=
 =?us-ascii?Q?T7veDWf9LjnvP1NTIOyiS5Vab1DVL1Q5f/4KrvElYFkqmwMvaYxDaiTPbzZw?=
 =?us-ascii?Q?DiiGSK0D4hdhxpYrV9rWP8tcwy/W+ZJTD6Ca1nY2Edl1f6aQYgw6JzKRWobQ?=
 =?us-ascii?Q?QJridOuA64GaKXHUlf/sqEDGZiFyEyVse9BWUdjp46kAxZcVHoItoCRr9fT2?=
 =?us-ascii?Q?B7vp5KdQm7RTAFYtXTDlOYgFInkZAstZUJYs0D3zi0/rdTR/6CbhND4easJS?=
 =?us-ascii?Q?1DpbkwoNEUWCD+cmeX0dvEOJHVLjXff0mlezRr1HUXYQFNcEKQ4zCMoMS3Aj?=
 =?us-ascii?Q?CE4V8qXy/shKzIEnx6ttf2/e2Pto/8Il2o3cbezIJTNEQR1y54FKOuBXA+bw?=
 =?us-ascii?Q?ZOMsVVOb0trtAwPWHfVYL2aZuWzRu4rW/0DrQ+rswqhDpGp0iGKLnITy/db9?=
 =?us-ascii?Q?PYuHV0akVwx9+Al4Tc5Hrc8lvjVmCYZb0hNCasLDn3kkM0POjp8CuCW5PLQo?=
 =?us-ascii?Q?ZQr4pQrHsWP4flAp7FZNKQllopC3/g8Hbsxs36+g28aqA8kGt8e59jzarT5d?=
 =?us-ascii?Q?Wi+2nbcvnBu0U0FyhuWVhKkNWO0EQ24B+B3d+OV9miiSNiAAoLDwZuIz6rbR?=
 =?us-ascii?Q?l301+mTqnDr1ARyxgQYdTHMS4kjN/vsfjkHn5YQm+irmaXy5b+xme/2VswD6?=
 =?us-ascii?Q?Ucz9Ugv3CAkiPH73PLuqUlqVCX/yVFKkI13E//JSRZhOYpGLcb12Qq8RGIn7?=
 =?us-ascii?Q?1Bh8x+kJPeZVHXa+zzopaf6XqQT3MX9WWgWEbGYJLL774UlY7O7QuS8aOnsR?=
 =?us-ascii?Q?U0NI6F/lEVoSavExyczxIBCjR1B4XdM+O3wxl2mvBGFkKngWKVE9UxS2NZsx?=
 =?us-ascii?Q?+q/8Hu5CU39MYGLtFpHeCzkBH9LM6LOIh64HWLGOc2Icm7JwDPZKwnU1Ervg?=
 =?us-ascii?Q?l9Tz0fB/KZqNihSbWDtPDMUmlC/ywSLBtgAXMikkXQgZwaYCmOofDPaFOrrI?=
 =?us-ascii?Q?SrsfNuPzZZwfu6tpgb7szjV4/haNJ4o5S9sLhl0lniLFkFdOQBqj8TJGRsYU?=
 =?us-ascii?Q?wiXugxc+6BvDzsboFk2M82SGxYvt9f2kY9JMjlJ880oLRLWzwL6LUO6BhNj7?=
 =?us-ascii?Q?zXSIFrIdASjaOzjvrARw5lFbdqQEwR8cNgP2cOQlolLWu9YDOvcARh3Z5Jk7?=
 =?us-ascii?Q?xZV8ebp0WBVjThlhN8BJ/AKXXbzDnthZjgK/ITYPaPYQ+vRiA7EObKw/yuRP?=
 =?us-ascii?Q?jk1sCMIePz6xIu2qR9oo55nPbFA0BhRBU+WHH8R1ieW/ZCFhoJC32H55MWGx?=
 =?us-ascii?Q?LcGjJwdgIkT6upprIGTUpyYicvFJxf8kiZIww7JzDaYmXMJ1t2gdwiswBs/A?=
 =?us-ascii?Q?2rHfuFI0rqkDljZstPTDvb0a+8hiXDXzceJQWo0WULspPdo8dVCVJAG4CvJ/?=
 =?us-ascii?Q?VM1+yUQHfrsMSrQOuLy1yHid7Nc8b67yOtHS9PgSRY3+6l8T?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5302.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eeaaff1b-c887-4237-3844-08df55d52e56
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 09:17:00.2692 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DicqhpNeY+7ZH6sCSqV0JAdzGekdvpkqoUIDHq7wFUWoQmX1OGefNIqP53uFUSNT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB9000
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
>From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> On Behalf Of
>will.aitken@amd.com
>Sent: Wednesday, December 9, 2026 5:04 AM
>To: amd-gfx@lists.freedesktop.org
>Cc: Lazar, Lijo <Lijo.Lazar@amd.com>; Aitken, Will <Will.Aitken@amd.com>
>Subject: [PATCH] Revert "drm/amdgpu: Abort guest trn during ras reset"
>
>From: Will Aitken <will.aitken@amd.com>
>
>This reverts commit ca2f4ac0fd0532a3309122ecdcd06a649ca2f955.
>
>There is a race condition where on a host initiated reset, sometimes the g=
uest is
>waiting longer than it takes for NV_MAILBOX_POLL_FLR_TIMEDOUT.
>After timing out, the guest currently unconditionally proceeds to do the f=
ollowing
>IDH_REQ_GPU_INIT_ACCESS, sees that the mailbox is down, assumes there's a
>ras recovery underway and drops the request for full access.  Programming =
registers
>via the rlcg fails after that and the guest cannot recover. Reverting unti=
l a safer solution
>is found.
>
>Signed-off-by: Will Aitken <will.aitken@amd.com>
>---
> drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c |  2 +-
>drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h |  2 +-
> drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c    |  7 ++----
> drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c    | 30 +++++++-----------------
> 4 files changed, 13 insertions(+), 28 deletions(-)
>
>diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>index 0af34b036ca8..cf04deaca15b 100644
>--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
>@@ -84,7 +84,7 @@ int amdgpu_virt_request_full_gpu(struct amdgpu_device *a=
dev,
>bool init)
>
>       if (virt->ops && virt->ops->req_full_gpu) {
>               r =3D virt->ops->req_full_gpu(adev, init);
>-              if (r && r !=3D -EBUSY) {
>+              if (r) {
>                       adev->no_hw_access =3D true;
>                       return r;
>               }
>diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
>b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
>index 7b0066758119..162dbe5d07c3 100644
>--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
>+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
>@@ -106,7 +106,7 @@ struct amdgpu_virt_ops {
>       int (*reset_gpu)(struct amdgpu_device *adev);
>       void (*ready_to_reset)(struct amdgpu_device *adev);
>       int (*wait_reset)(struct amdgpu_device *adev);
>-      int (*trans_msg)(struct amdgpu_device *adev, enum idh_request req,
>+      void (*trans_msg)(struct amdgpu_device *adev, enum idh_request req,
>                         u32 data1, u32 data2, u32 data3);
>       void (*ras_poison_handler)(struct amdgpu_device *adev,
>                                       enum amdgpu_ras_block block);
>diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>index e9e3bf792569..e8986142752c 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
>@@ -126,9 +126,8 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *adev=
,
>enum idh_event event)
>       return -ETIME;
> }
>
>-static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
>-            enum idh_request req, u32 data1, u32 data2, u32 data3)
>-{
>+static void xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
>+            enum idh_request req, u32 data1, u32 data2, u32 data3) {
>       u32 reg;
>       int r;
>       uint8_t trn;
>@@ -169,8 +168,6 @@ static int xgpu_ai_mailbox_trans_msg (struct amdgpu_de=
vice
>*adev,
>               dev_err(adev->dev, "Doesn't get ack from pf, continue\n");
>
>       xgpu_ai_mailbox_set_valid(adev, false);
>-
>-      return r;
> }
>
> static int xgpu_ai_send_access_requests(struct amdgpu_device *adev, diff =
--git
>a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>index f6e99b07c074..711b68dee577 100644
>--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
>@@ -82,22 +82,12 @@ static uint8_t xgpu_nv_peek_ack(struct amdgpu_device
>*adev)
>       return RREG8(NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE) & 2;  }
>
>-static bool xgpu_nv_rcvd_ras_intr(struct amdgpu_device *adev) -{
>-      enum idh_event msg =3D xgpu_nv_mailbox_peek_msg(adev);
>-
>-      return (msg =3D=3D IDH_RAS_ERROR_DETECTED || msg =3D=3D 0xFFFFFFFF)=
;
>-}
>-
> static int xgpu_nv_poll_ack(struct amdgpu_device *adev)  {
>       int timeout  =3D NV_MAILBOX_POLL_ACK_TIMEDOUT;
>       u8 reg;
>
>       do {
>-              if (xgpu_nv_rcvd_ras_intr(adev))
>-                      return -EBUSY;
>-
>               reg =3D RREG8(NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE);
>               if (reg & 2)
>                       return 0;
>@@ -151,7 +141,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev=
,
>enum idh_event event)
>       return -ETIME;
> }
>
>-static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
>+static void xgpu_nv_mailbox_trans_msg (struct amdgpu_device *adev,
>             enum idh_request req, u32 data1, u32 data2, u32 data3)  {
>       int r;
>@@ -164,9 +154,6 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_dev=
ice
>*adev,
>        * will return immediatly
>        */
>       do {
>-              if (xgpu_nv_rcvd_ras_intr(adev))
>-                      return -EBUSY;
>-
>               xgpu_nv_mailbox_set_valid(adev, false);
>               trn =3D xgpu_nv_peek_ack(adev);
>               if (trn) {
>@@ -188,8 +175,6 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_dev=
ice
>*adev,
>               dev_err(adev->dev, "Doesn't get ack from pf, continue\n");
>
>       xgpu_nv_mailbox_set_valid(adev, false);
>-
>-      return r;
> }
>
> static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *=
adev,
>@@ -207,11 +192,7 @@ static int
>xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
>               goto out;
>       }
>
>-      r =3D xgpu_nv_mailbox_trans_msg(adev, req, data1, data2, data3);
>-      if (r =3D=3D -EBUSY) {
>-              dev_warn(adev->dev, "Ras interrupt detected, dropping reque=
st
>0x%x\n", req);
>-              goto out;
>-      }
>+      xgpu_nv_mailbox_trans_msg(adev, req, data1, data2, data3);
>
>       switch (req) {
>       case IDH_REQ_GPU_INIT_ACCESS:
>@@ -619,6 +600,13 @@ static void xgpu_nv_ras_poison_handler(struct
>amdgpu_device *adev,
>       }
> }
>
>+static bool xgpu_nv_rcvd_ras_intr(struct amdgpu_device *adev) {
>+      enum idh_event msg =3D xgpu_nv_mailbox_peek_msg(adev);
>+
>+      return (msg =3D=3D IDH_RAS_ERROR_DETECTED || msg =3D=3D 0xFFFFFFFF)=
; }
>+
> static int xgpu_nv_req_ras_err_count(struct amdgpu_device *adev)  {
>       return xgpu_nv_send_access_requests(adev,
>IDH_REQ_RAS_ERROR_COUNT);
>--
>2.43.0

