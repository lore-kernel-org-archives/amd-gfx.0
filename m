Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DA9606A331
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X/rtFMSI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A3451123A2;
	Wed,  2 Dec 2026 16:30:54 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012013.outbound.protection.outlook.com
 [40.107.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED0FE1123A2
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 16:30:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mVmhzE7k4r187kdPOqWJE9O2JhDXVSDY44SF+f5xEnOVpbnz3Q2LfHUK5kbR1IEjmvuocRWJzJJobEtGcOW09tD4es9xGoG/7VHqQfUyYoBG3d6bGabC/dB19Y4uEChpgIUHesRlR0z0reOlihxBvN6wVnH1W9wfYB3VDzyJlxXxKJnMoao4wczDNSFJiYoDx74XtuA0uetd9h/qTpldCfcumv1NwjbubfWiv6xhRd7+ewqCB9s/JJoh3df3RsYPmC6oos9wnDUpJoMbjd5vPcz6WwFkiBbGaPE9azaoCp59LJ5w+0EcRt2myif6nelNFoN6J1v1CUhBkQiEEh7Hgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N6lAVpV4zH5Xp29L69Qur05D4c6a6Anjk012PRynQpk=;
 b=M9Nw6GqshN3E6W4kqmP+gAuGpuUQhvDxE0LP0kxGf3XxJCHlmtvnQhHrlOZQQz5boHnmgBLkcZFgWKPrZDfKDuhzMOhQYBatQN30+WgssFAWYLpOKeAPEFzZ0T5TLL3NhXaRfhPEuPjjTZAAMnMQtWpg2n4GiDi1M3KM/WfKBRL3aywuboyhVIsk8Znu/XuLgCyBluf2y1dxJwOLkzJ3ZI/dhhANWNgaBoeq4Gn32egeJoEvFhGMYsMYC7t51nGksl4Q4yaMU5tIiLHLi52TESqIljYF0AXU3fJ/8eWN+fHZp6OW1VqZeDKZRd8qnSZcWU0OBMve1ZS2fd2PB3G94A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N6lAVpV4zH5Xp29L69Qur05D4c6a6Anjk012PRynQpk=;
 b=X/rtFMSIZix+XavKgwtWoKvmYULUVqeCjZCKHK/3oShm0Cdn1Kovln1rWkGZKXdwPewDqpeenPCtOxKzjqOd7+8LYxyrucgBoNZtn1Hot8A8v16Epgwrgp1q8GqW9cShhDnZd3/CZAV/+bRMV65E6xS442cYBC1Azm01Fxpy0x4=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by CH3PR12MB9395.namprd12.prod.outlook.com
 (2603:10b6:610:1ce::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:30:43 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:30:43 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "kernel-dev@igalia.com" <kernel-dev@igalia.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, Alex Deucher <alexdeucher@gmail.com>, "Kuehling,
 Felix" <Felix.Kuehling@amd.com>
Subject: Re: [PATCH v4 6/7] drm/amdgpu: Add context handle renaming operation
Thread-Topic: [PATCH v4 6/7] drm/amdgpu: Add context handle renaming operation
Thread-Index: AQHdX8oUV6bd6swE/UGTnB3DMKXFJrdKNPmH
Date: Wed, 2 Dec 2026 16:30:43 +0000
Message-ID: <CHAPR12MB999247E715809075B767A515C4EF4C2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261019130159.11739-1-tvrtko.ursulin@igalia.com>
 <20261019130159.11739-7-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261019130159.11739-7-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-02T16:30:42.709Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|CH3PR12MB9395:EE_
x-ms-office365-filtering-correlation-id: 8f472515-1f6b-4833-0c56-08df50919c2f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
x-microsoft-antispam-message-info: wVUm750U1+vV6VIvF0KH01gkzemP2LXZxW0ZY9v7XujD+9B1HJuzzUdBJM+Ld6V2fSr8evB9sETzM2W9Y7RLUeQfReS8/2udu6SydT225B5MdViC7QIBJ/z6oFIEUq3d6GulLtlwR2m9GSKXmenKa85BqXNaM0HCsm0+GdQAOjLqT9OXpng5lnRfQRVo5q/xQU8nqg6VQnCI64B3WSYfsnQS8JksGQa1U/HFLxt10g+ml4ZGKuo9fVkkhDuV0vEKhDNBN8/DxMdefkPbtaAayjnDsqJhqMgXmjgdZqdEskrcKy0wX8H9uazynvJONz/2yID6FXC7jzUKkDr7J2AmhbEMqd/4hRwG+WU3K0MjmeAuPN412pE8LvCV3ixgFplg+ML9C0T/1q0nRXzowpi4kHGa4kvCEqccmj6dxXntT+4/Jy6EfroHkJ7KZVUbiur8GkOBmVtUq1wGIIta+4omFKy9zxsfTol/vfrk5yn7XNuQfoxcJ/x3vuOhG3t6X10++LxjSUUU61lTIZnv2lOENMRW89n8l08S3bEAgqmGTL+MTFyVJfMI776X6kf6bluEfmfuwdO6S0qu428WBLeDiDHVEhmhF4Y3jKaU5j5slZ5WiIuDily1CDcyZV5viRugwEy7DGyNZzR/mjzupoMW3zxZb7kUWU3GnTqqzvRs7Mu4CMlOMs5Qenu3CP/z6k+0cvCE6x+OFM7Ro67FkIq7MgElbrtUTel/qvAkj2PfvUk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?8qqrWeXq9aIZXnK1rlL4I7ySdBvC67rcIeRf4q0LYw5VSPDceHDvYKMIdhIU?=
 =?us-ascii?Q?IYcfR9bBOHFHmQcZzhpfg4lWQPzt9DGXRfCPmg/ytxDD6xHo7jOOsskZrpUo?=
 =?us-ascii?Q?T1cCKQptZeScbzxvb5xSbggaPagA9wY9vYx4V/XLZRTSuAUCk7/X7I1YSIiY?=
 =?us-ascii?Q?PmDjYw/VzmoqAaii/jj7Iq1oLpJ3OzsfsxSq8I9cOhlgCmO65Ul6xZvIv8Dc?=
 =?us-ascii?Q?rsip0njhLeKZrsNMPm7maNvlp5Lje629FVmoObxX8eGX0HVBzMRtM2NXb9PW?=
 =?us-ascii?Q?KrgX16lNL2ikehpTuLkjIZ4SQIy098EgVc7RiDqcSuQWhQNO247If9Yi6iC4?=
 =?us-ascii?Q?Hb9KNIb3REa1Z+vdED9JX8Yv0akzSHkV50P6KNrtOKSUArkDU7DV55DKlQkZ?=
 =?us-ascii?Q?t05Iao1xjBeDzMUDhSZS9itQoB62LlW4OoFPj7mb0/BXDyBRlwQMzAXbZQ3/?=
 =?us-ascii?Q?a9VbRMgqKDr6gDK5yNwlioOYm8J8tG8tZqJxUUfIhRl+ZO7KOjuxs6nmEeW2?=
 =?us-ascii?Q?zk9hBQvzYWr7YXVvUNV/vT2rZ26L1dsT7nXvESo14hm5naPIAg4hCIF9by1e?=
 =?us-ascii?Q?1Z6klMuCSGXju5WQLmR75ETc2IQ1VMKHJlLcy0ked+qShwKUm5LEipdGkJSl?=
 =?us-ascii?Q?jIYT0vDEURZ822J/ihGxWVIs47OntZhM8PSsQeI89KqtinujtFKsEhgthmTK?=
 =?us-ascii?Q?c1SHnVThhaB51Ws5te3CUHh7U760P0pq0hf5KjdzOUebdcEmRjsjFzdfQ173?=
 =?us-ascii?Q?oEVTYH6CoXAcZKkxXp8BuWu1zUJqla4jlQIVjGEsBYncUPGoy1ozdRbKhX6v?=
 =?us-ascii?Q?nVkW86MNzZ2JbyNeYMRgeBLtcyEnBlYVw+cXE1JOjd89n+pFqqaUqAPcPY0g?=
 =?us-ascii?Q?2xztn0fp9mMV7ETs+h5dWOPz2Bvrjj1BHICaw2BX3pJ7LQ3Sd8M0S8IN5rxp?=
 =?us-ascii?Q?fxbPnxOoc4Lab0032ZyXGNaPtYHhMhgEJVWMy+AEKz6wlqTFSJxDXI7Y/GnL?=
 =?us-ascii?Q?0HGlDO0n+Dl7WcvGCvy8VixDR+IiO1XRWCRNbO8qaDVgW71lbqt+BdCRvFSV?=
 =?us-ascii?Q?CIp1SNNUWRnsVzr9rIWGUysu6Gy9C45slY2hL+9llDiA/yfH/YevL0z2Ldlc?=
 =?us-ascii?Q?ewt8BviOYF6JW/w1bXdRwX5/gtMmqHONmiOjRuGCl5ymrLpe7NGZoQxwMOMW?=
 =?us-ascii?Q?WFra9V05g1BpS3bvILheryGfluQ8SuNgl8+WQYH+dCli7MD0rHekhupgGh93?=
 =?us-ascii?Q?8asMAmS2CwvnFiLCWugD7fZDY+CicgtQnL18kumRC+TeE/sdwi7BCfKNepO2?=
 =?us-ascii?Q?CrtL02kLu2pee4itoXJc+QtLGkq87t7qZVjRTED/Rr950hk4XpgLW32wO3fL?=
 =?us-ascii?Q?djpAXwHVwcFMsGlLqhRvJkkOhmTofOQhW60cv+TEd/4y3RODXAo/7b/53lZF?=
 =?us-ascii?Q?l+KP1g2hz2zLO8iabdlVSQ/5/rLZKS3a3Z7I5kxRvDtIH/BorCeusFyrdMEI?=
 =?us-ascii?Q?pxcmB0EX8k/l8ytC/w/TKVbij9dVWt3D88nR460C1DIktTvuVajVnVQmPNVt?=
 =?us-ascii?Q?ebzYcKzk7ClpikwjSHrNbCJrNN6NPMojNhU8U9jgi1EwXMFkDGmnw6JJ4Gay?=
 =?us-ascii?Q?4Xa4YP4F2fr/t14p5PGQyAA0sHteMllcmV0oy4dto2PJhbyCS9CJEW2/YnCS?=
 =?us-ascii?Q?JUDY+lztBOq06Wcq1acomKmGen7S4qqbslzXdxOj0Skjgv9o?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f472515-1f6b-4833-0c56-08df50919c2f
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:30:43.0066 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: olzHqEVCDXNDFgkxV72BJbvuY0ahlSog03RmyUZxowaGfZapEFJvDNk3jne/37hS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9395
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


>+       case AMDGPU_CTX_OP_CHANGE_HANDLE:
>+               r =3D amdgpu_ctx_change_handle(fpriv, id, args->in.flags);
>+               break;

If we're going to be reusing the flags field for non-flags purpose, can we =
leave
a comment saying so in the input struct?

Otherwise looks good to me

David Francis

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Monday, October 19, 2026 9:01 AM
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com; Francis, David; Koenig, Christian; Alex Deucher;=
 Kuehling, Felix; Tvrtko Ursulin
Subject: [PATCH v4 6/7] drm/amdgpu: Add context handle renaming operation

Identical in principle to DRM_IOCTL_GEM_CHANGE_HANDLE, we need a method
for renaming the driver specific context handles.

We add a new operation (AMDGPU_CTX_OP_CHANGE_HANDLE) to the
DRM_IOCTL_AMDGPU_CTX ioctl.

Source handle is given in the existing input handle field, while the
destination handle needs to be passed in the existing flags field.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 41 +++++++++++++++++++++++++
 include/uapi/drm/amdgpu_drm.h           |  1 +
 2 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/=
amdgpu/amdgpu_ctx.c
index 5eb156d72db9..d47ccbe7ab52 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -518,6 +518,44 @@ static int amdgpu_ctx_free(struct amdgpu_fpriv *fpriv,=
 uint32_t id)
        return ctx ? 0 : -EINVAL;
 }

+static int amdgpu_ctx_change_handle(struct amdgpu_fpriv *fpriv,
+                                   uint32_t old, uint32_t id)
+{
+       struct amdgpu_ctx_mgr *mgr =3D &fpriv->ctx_mgr;
+       XA_STATE(xas, &mgr->ctx_handles, id);
+       struct amdgpu_ctx *ctx;
+       int r;
+
+       if (!old || !id || old =3D=3D id)
+               return -EINVAL;
+
+       do {
+               xas_lock(&xas);
+
+               ctx =3D xa_load(&mgr->ctx_handles, old);
+               if (!ctx) {
+                       r =3D -EINVAL;
+                       goto unlock;
+               }
+
+               if (xas_load(&xas)) {
+                       r =3D -EBUSY;
+                       goto unlock;
+               }
+
+               xas_store(&xas, ctx);
+               r =3D xas_error(&xas);
+               if (r)
+                       goto unlock;
+
+               __xa_erase(&mgr->ctx_handles, old);
+unlock:
+               xas_unlock(&xas);
+       } while (xas_nomem(&xas, GFP_KERNEL));
+
+       return r;
+}
+
 static int amdgpu_ctx_query(struct amdgpu_device *adev,
                            struct amdgpu_fpriv *fpriv, uint32_t id,
                            union drm_amdgpu_ctx_out *out)
@@ -716,6 +754,9 @@ int amdgpu_ctx_ioctl(struct drm_device *dev, void *data=
,
                        return -EINVAL;
                r =3D amdgpu_ctx_stable_pstate(adev, fpriv, id, true, &stab=
le_pstate);
                break;
+       case AMDGPU_CTX_OP_CHANGE_HANDLE:
+               r =3D amdgpu_ctx_change_handle(fpriv, id, args->in.flags);
+               break;
        default:
                return -EINVAL;
        }
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 7f7aae3c2498..ac0e7811c389 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -261,6 +261,7 @@ union drm_amdgpu_bo_list {
 #define AMDGPU_CTX_OP_QUERY_STATE2     4
 #define AMDGPU_CTX_OP_GET_STABLE_PSTATE        5
 #define AMDGPU_CTX_OP_SET_STABLE_PSTATE        6
+#define AMDGPU_CTX_OP_CHANGE_HANDLE    7

 /* GPU reset status */
 #define AMDGPU_CTX_NO_RESET            0
--
2.56.0

