Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB34606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 11:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y9dijrUF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FC881121EE;
	Wed,  9 Dec 2026 11:24:57 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011045.outbound.protection.outlook.com [52.101.57.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26B801121EE
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 11:24:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tqE3DGkcV+DExdVYlMLbtIz6o59SJSEnmmu054UxauRy5mneIoZ+qm34ILaP6nhjSFQvCJkGFfSgtmI9CqkwoDU8uUAYgvSLQVP5Bv3AWGk0XFLt2y4USYU5zm7SW6rrwj48p6MrcCnQXGONxSRHvvKyUXIaR0FGJl3MyITtCa5iDNeh65ffN+TtdrsO73yUlOFHrIuVv0/Vyi0n9F6hf5o45q7mqzZ1Aa/T7s8uTQJ6/04DEfFkpWXFvSpO18wzbbl6lGwvGsZ56mdZghE0rH4qrEfXVzpPMFmavOAxG1rxw+hLp/Y+HPOLth8y1UkouoCU3t5R/m8sf9hQVXyzNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zgUPpv1e0XUov6wLTlLvj0ak8YDrLWstrkwFPc1fH64=;
 b=rGM7KQZqfHtIVEXepk2XMaTQnsGtO7ctsUDGyFMOzVA/4i9XoVrb27fn2XhDAULiTRz+Hp5oxsco3hXyYizvFviGHDOpp9PrDpeUoWuHEOMsrofxgJoMYOqGL6f3QOt8KtJ+lrvk4h54kQrR9M6LhGiEoGLgs+4dhl7TMSlj5zJ39PaSHSFuOp5JVvJEoIybkE3YXtdnEORFdwzCU8O4y5fVHpfU1mz9JMyeE4O86t3BOOB754PeuSTMYWzlVbgjSquM8MnJNg4LsyI8eDVBUAc/7FxCaY+nFxe0FKPuxQVLtKswz9KsVVh1ev6VcCyDemXuyHaRfRyFU86YQwTEZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zgUPpv1e0XUov6wLTlLvj0ak8YDrLWstrkwFPc1fH64=;
 b=y9dijrUFEgtoOTC0uuKkbzaRJ1ti1kPProOxFMn/4ZN3zEgcvWHDthZCE4lkdkkuAsmdXHm8Wr54si0/W7WnkuBLICMsnW5bPh9pTAhHbj9l5UD0hvon1ntTfnZd9qHIuSgJ1hRhEkcs65s1cVKj46W/juxoXojRZg9funRxkkg=
Received: from CH1PR12MB9598.namprd12.prod.outlook.com (2603:10b6:610:2ae::10)
 by FT1PR12MB266007.namprd12.prod.outlook.com (2603:10b6:170:26::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 11:24:47 +0000
Received: from CH1PR12MB9598.namprd12.prod.outlook.com
 ([fe80::1cf8:469b:2c4:1dd]) by CH1PR12MB9598.namprd12.prod.outlook.com
 ([fe80::1cf8:469b:2c4:1dd%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:24:47 +0000
From: "Indic, Vladimir" <Vladimir.Indic@amd.com>
To: "Six, Lancelot" <Lancelot.Six@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Ahmadi, Mohina" <Mohina.Ahmadi@amd.com>, "Cornwall, Jay"
 <Jay.Cornwall@amd.com>
Subject: Re: [PATCH v2 1/2] drm/amdkfd: fix gfx12.1 trap handler restore
 barrier
Thread-Topic: [PATCH v2 1/2] drm/amdkfd: fix gfx12.1 trap handler restore
 barrier
Thread-Index: AQHdh024zHbuB+ZXvkeQgCU+d8h3V7dUkNpJ
Date: Wed, 9 Dec 2026 11:24:47 +0000
Message-ID: <CH1PR12MB9598C51A3AA55055EA913C139A552@CH1PR12MB9598.namprd12.prod.outlook.com>
References: <20261208195234.217140-1-lancelot.six@amd.com>
In-Reply-To: <20261208195234.217140-1-lancelot.six@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-09T11:24:46.842Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH1PR12MB9598:EE_|FT1PR12MB266007:EE_
x-ms-office365-filtering-correlation-id: a4893c4f-efcf-4792-a910-08df55e70849
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|8096899003|11063799006|261009223027099003|18002099003|22082099003|261021121427099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261021123027099003|10067099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: VFvuQyqgekdxbLVJHw4Qe6SCpW1P99NiCJ901lRXvAyuA/dIg8myjb1/jQtH08DGHDQxrBAmMopQC00kOxk4GmNmVD5MVxXNNKXsq7fyp12HxdOsHb2N2K+FwHUfW5bOPHmFQRMZr6goMQJxgyOWq90gnShevtzttzaCDY3RC35C/4WTUAkaG8+JtEghpBHi+Kvx4yuTgL6RB0dyUkr9qvjSDJlvBOdZF8VZfJjE8eM0fgEURqy+JtbJj/xFMXtteX2HcnZts+Q+gKV9k2N/zFAYpdvef4YnOCmiLsOKtL7AYaeN+PRTfRlsNSHsCQfrsz3dd3+N3MvdvAvdYrM8ON1Jle5B1DVfEYhVrKenrbEV8AYrPoUXExq/iLStGwBDaWWQFoHv/s32vD++npZ8qNLYbAn6CFVLn7QZ6R4u7YYTgcx5UHbHzQsLJgaO+75vEimgC6RxCnj6Gr0Zl3iHQe43klZTDSgXfGbXeZjLAHrwuP5LQoHOVsSTSd95RO3BU09EX9YmyTS/SNxaSsS19Oa5LO7UmCCWqEWhp5UV9e0nuwUpslKCeR+Kle7ZxOG2dVpRD5Yg/xpb9f1zAwVDn0yNOJJyLyhHjOLN24KBOGfHnPnHRA0QbO49PYuSYEFGql3mQDo+53n748RxMIFjixb3e/yhgSV0GfGBPLtiD8vprItyIdxfjdfe17mwXc14KhoLFpYJtRBhkxT4cTVhQGRcaHFvrD7EWP/5Azz+Y38=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH1PR12MB9598.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(8096899003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003)(261028144727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ro8vfcPdQg2Cc3AAF/lEFg+Pxra2pcHliCS5br2hE6mYMtBekuZzdpTCaUZa?=
 =?us-ascii?Q?xqHeRXQH0JQ5Sxriff/TSU3dbw2LSuvkMWrV1iwCxVKBI3k+uGookUD1ju9O?=
 =?us-ascii?Q?oZ+NqeN0jrpuk0ewDKOXWW3eQuSUboSGxuMWQOQkFsANrlQFV7iG4rv/HqYe?=
 =?us-ascii?Q?1f+x/fLEutHjxGFbYg5PjOp5amgYRw0uyT06v/ALVAfim9gqi9isM+4+3Gkn?=
 =?us-ascii?Q?MbzuAHLYK4EvlfU2Jlzdvgq70dTwNPR4gyB0YB6/rPM69XxScR5kAn4nb6uY?=
 =?us-ascii?Q?NgQIsd647/kNrXZ5aMBtLrZein8CVqACNfbILN+fr+p3kUSJtGlgcnngJZsc?=
 =?us-ascii?Q?qxEvcvXNhI2JuMRkmhe+5e4SsktBzzgNaFVfMUWsR41xh/DYN+CNorwy4D0P?=
 =?us-ascii?Q?gWBeI0GanJNhU7oPge1RDvNz1tjGvEFW21Kg32xHW5ODs/VYhwZuLTyoAYfj?=
 =?us-ascii?Q?FRwkqGTT37K/07SR7lyqN+ZfYa1reeMzFU18pDLcc8k/8JDvPnocMKnxO1je?=
 =?us-ascii?Q?xmVjcjmDrpgFK26Bmge441ngUZZEUDQGpgceOsMT5r+HS5KvUB15YEsC+NM5?=
 =?us-ascii?Q?9gwRZ800PvbDRwFtb7yIKo9fagaHheZho4ZHjpV1V/HvOEd6ZYxW7Gd3DKJd?=
 =?us-ascii?Q?md34KJX3hlDa2AYxNBiOg3Rvgv6K0tUOH7KR3YUwCnSNIKP+2qQpAFXi1kV8?=
 =?us-ascii?Q?/fKKAJxpkeB0q0JT7ArbMGstJlnlHg7i70Tv363cbEiJzV89Gz0wUxSRaIZP?=
 =?us-ascii?Q?/jTWcXCETXxib4EGFtp8H73Vxw5jv/aVFAAks0wSfLmQDDIa3pS53z+wfVZu?=
 =?us-ascii?Q?Ii2JU5yIa6CSvnCu7RjDcBVG0V19XaeawHgpEolBH7Ev2zkR4ZYfcqcXkpiV?=
 =?us-ascii?Q?Elb/qBs3/GTkoAZvX5o9rLSov81ozexDrc1SnjpbR7sJQ6FJuEe/H/0SGmTL?=
 =?us-ascii?Q?qrqE2kX+/vu5fVODJ5gpLxdzOK8Q0zafgH26L3RsPMiJp1KfF6y0+O0V3vGB?=
 =?us-ascii?Q?Jsvbow75AeCGeVbRoY6Veigi4uWbBVLWQtlbk8/7CsPhBnEWyPbzTTSHQ8Nf?=
 =?us-ascii?Q?5g5wH6J1/qLR/aUuEBQelpFrfEPW2BkXmR+X/7xrnB3ZnHdxlFu10RLemenp?=
 =?us-ascii?Q?Tg8N4YlosrEMwgMgVpriGRlsFupDMS9hBYaJ7vpwyose0jlxstlyG/FMEfrX?=
 =?us-ascii?Q?SjpAscDwMvUAIStRkdzR5Zkl0znXTWCqWMxJqXqxN19gSi52/twTUyw0HcQL?=
 =?us-ascii?Q?59Rz8XRkxMXsyUwdrFgDsbVLonaRVOREwOkh5b/ICneOgkHHVbsdaTYSDdab?=
 =?us-ascii?Q?fifVWQ+sYSNLsXd9Nxeoicy54oHQAWUWuaTZD51uE6TFLVMqtZ4CLEUITNDe?=
 =?us-ascii?Q?936wfmN2ORhRKMxWlkPcUSDGokpcyR3jfAndABpQEcxmMq7qcl1O0QQxX7SM?=
 =?us-ascii?Q?+I8JGoPloaIcngCXvdGIgZkD7LklkkPQ8C/oeuzJeGIzYGgt2rDeq+stHmhh?=
 =?us-ascii?Q?Y8s/tnSLIIc6Vf4c7PBV8eS4+sMWV2tNQJpFqQQpaz7u2MkQJlOgS2UOf26M?=
 =?us-ascii?Q?L6KiJhygLgG3HB69xwaal9+krV3w4F1mbItQMbTknP2Zsn9EYnhaYnd7flVz?=
 =?us-ascii?Q?T9gBHCMhRWOCW60C70n+XA30+FW20B8KVTqJjSgWnCSbYTNHlBz1JVA85cB6?=
 =?us-ascii?Q?VYgAIhOTjxEl9cTolN+r3pbpgLEd+NGxVlr+6y36ANnzXBOpXK46nulb5X8y?=
 =?us-ascii?Q?9QIOVXF0/g=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_CH1PR12MB9598C51A3AA55055EA913C139A552CH1PR12MB9598namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH1PR12MB9598.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4893c4f-efcf-4792-a910-08df55e70849
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 11:24:47.4722 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pDs4yN7pbykkEXoB59ibHdyTYXGK3745EbBW8uIrmcGGJ589tOd7hoKoWQpBenGMWoce2SPiKES9xCXZ1f7l5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB266007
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_CH1PR12MB9598C51A3AA55055EA913C139A552CH1PR12MB9598namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

AMD General

Hi Lancelot,

Thanks for the patch. LGTM, approving!

BR,
Vladimir

Reviewed-by: Vladimir Indic <vladimir.indic@amd.com>

________________________________
From: Six, Lancelot <Lancelot.Six@amd.com>
Sent: Tuesday, December 8, 2026 8:52 PM
To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>
Cc: Six, Lancelot <Lancelot.Six@amd.com>; Ahmadi, Mohina <Mohina.Ahmadi@amd=
.com>; Indic, Vladimir <Vladimir.Indic@amd.com>; Cornwall, Jay <Jay.Cornwal=
l@amd.com>
Subject: [PATCH v2 1/2] drm/amdkfd: fix gfx12.1 trap handler restore barrie=
r

In "function restore_barrier_signal_count", the trap handler restores
the barrier signal count stored in s_restore_tmp.  The trap handler
takes the top 16 bits of the register but the signal count is only 7
bits wide (bits 22:16).  Any data in the bits above cause the trap
handler to signal the barrier too many times, corrupting the barrier
state.

Fix by only extracting the correct bits out of s_restore_tmp.  On gfx12,
bits above the signal count are always 0, but for consistency this
change applies to both gfx12 and gfx12.1.

v2: - Add appropriate Signed-off-by tags
    - Extent the patch mesage to explain that the change affects gfx12
      for consistency but has no impact there

Signed-off-by: Lancelot SIX <lancelot.six@amd.com>
Co-developed-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Signed-off-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
Cc: Vladimir Indic <vladimir.indic@amd.com>
Cc: Jay Cornwall <jay.cornwall@amd.com>
---
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler.h    | 242 +++++++++---------
 .../amd/amdkfd/cwsr_trap_handler_gfx12.asm    |   2 +-
 2 files changed, 123 insertions(+), 121 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/d=
rm/amd/amdkfd/cwsr_trap_handler.h
index 354eb20d9cbcc..9e4889f4ffbe9 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h
@@ -3943,7 +3943,7 @@ static const uint32_t cwsr_trap_gfx12_hex[] =3D {
         0x00030000, 0x807d847d,
         0x8070ff70, 0x00000400,
         0xbf0a7b7d, 0xbfa2ffe9,
-       0xbfa0014c, 0xbef4007e,
+       0xbfa0014d, 0xbef4007e,
         0x8b75ff7f, 0x0000ffff,
         0xbef1007f, 0xb8f20742,
         0x84729972, 0x8b6eff7f,
@@ -4084,36 +4084,36 @@ static const uint32_t cwsr_trap_gfx12_hex[] =3D {
         0xb96ef812, 0xf4601bbb,
         0xf8000030, 0xbf8a0000,
         0xb96ef813, 0x8b6eff7f,
-       0x04000000, 0xbfa1000b,
+       0x04000000, 0xbfa1000c,
         0xf4601bbb, 0xf8000038,
         0xbf8a0000, 0xbf0d806e,
-       0xbfa10006, 0x856e906e,
-       0x8b6e6e6e, 0xbfa10003,
-       0xbe804ec1, 0x816ec16e,
-       0xbfa0fffb, 0xbefd006f,
-       0xbefe0070, 0xbeff0071,
-       0xb97b2011, 0x857b867b,
-       0xb97b0191, 0x857b827b,
-       0xb97bba11, 0xb973f801,
-       0xb8ee3b05, 0x806e816e,
-       0xbf0d9972, 0xbfa20002,
-       0x846e896e, 0xbfa00001,
-       0x846e8a6e, 0x806eff6e,
-       0x00000240, 0x806e746e,
-       0x826f8075, 0xf4605c37,
-       0xf8000010, 0xf4605d37,
-       0xf8000020, 0xf4601e77,
-       0xf8000034, 0xbf8a0000,
-       0x8b6dff6d, 0x0000ffff,
-       0x8bfe7e7e, 0x8bea6a6a,
-       0x936eff77, 0x0002001a,
-       0xb96ef81a, 0xb97af804,
+       0xbfa10007, 0x936eff6e,
+       0x00070010, 0x8b6e6e6e,
+       0xbfa10003, 0xbe804ec1,
+       0x816ec16e, 0xbfa0fffb,
+       0xbefd006f, 0xbefe0070,
+       0xbeff0071, 0xb97b2011,
+       0x857b867b, 0xb97b0191,
+       0x857b827b, 0xb97bba11,
+       0xb973f801, 0xb8ee3b05,
+       0x806e816e, 0xbf0d9972,
+       0xbfa20002, 0x846e896e,
+       0xbfa00001, 0x846e8a6e,
+       0x806eff6e, 0x00000240,
+       0x806e746e, 0x826f8075,
+       0xf4605c37, 0xf8000010,
+       0xf4605d37, 0xf8000020,
+       0xf4601e77, 0xf8000034,
+       0xbf8a0000, 0x8b6dff6d,
+       0x0000ffff, 0x8bfe7e7e,
+       0x8bea6a6a, 0x936eff77,
+       0x0002001a, 0xb96ef81a,
+       0xb97af804, 0xbe804ec2,
+       0xbf94fffe, 0xbe804a6c,
         0xbe804ec2, 0xbf94fffe,
-       0xbe804a6c, 0xbe804ec2,
-       0xbf94fffe, 0xbfb10000,
+       0xbfb10000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
-       0xbf9f0000, 0x00000000,
 };

 static const uint32_t cwsr_trap_gfx9_5_0_hex[] =3D {
@@ -5098,7 +5098,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[]=
 =3D {
         0x018c0000, 0x00030000,
         0x807d847d, 0x8070ff70,
         0x00000400, 0xbf0a7b7d,
-       0xbfa2ffe9, 0xbfa0018b,
+       0xbfa2ffe9, 0xbfa0018e,
         0xbef4007e, 0x8b75ff7f,
         0x01ffffff, 0xbef1007f,
         0xb8f20742, 0x84729972,
@@ -5243,67 +5243,68 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex=
[] =3D {
         0xb96ef812, 0xf4601bbb,
         0xf8000030, 0xbf8a0000,
         0xb96ef813, 0x8b6eff7f,
-       0x04000000, 0xbfa10022,
+       0x04000000, 0xbfa10024,
         0xf4601bbb, 0xf8000038,
         0xbf8a0000, 0xbf0d806e,
-       0xbfa1001d, 0x856e906e,
-       0x8b6e6e6e, 0xbfa10003,
-       0xbe804ec1, 0x816ec16e,
-       0xbfa0fffb, 0xbef800ff,
-       0x00000080, 0xbefd0081,
-       0xf4601bbb, 0xf0000000,
-       0xbfc70000, 0x80788478,
-       0x937eff6e, 0x00070004,
-       0x847e907e, 0x8c7d7e7d,
-       0xbe80517d, 0x917dff7d,
-       0x007f0000, 0x856e906e,
+       0xbfa1001f, 0x936eff6e,
+       0x00070010, 0x8b6e6e6e,
+       0xbfa10003, 0xbe804ec1,
+       0x816ec16e, 0xbfa0fffb,
+       0xbef800ff, 0x00000080,
+       0xbefd0081, 0xf4601bbb,
+       0xf0000000, 0xbfc70000,
+       0x80788478, 0x937eff6e,
+       0x00070004, 0x847e907e,
+       0x8c7d7e7d, 0xbe80517d,
+       0x917dff7d, 0x007f0000,
+       0x936eff6e, 0x00070010,
         0x8b6e6e6e, 0xbfa10003,
         0xbe804e7d, 0x816ec16e,
         0xbfa0fffb, 0x807d817d,
-       0xbf08907d, 0xbfa1ffec,
+       0xbf08907d, 0xbfa1ffeb,
         0xf4601bbb, 0xf800003c,
         0xbfc70000, 0xbf0d806e,
-       0xbfa1000c, 0xbf0d9a7f,
+       0xbfa1000d, 0xbf0d9a7f,
         0xbfa10002, 0xbf068180,
         0xbe804fc4, 0xbf94fffc,
-       0xbfa10006, 0x856e906e,
-       0x8b6e6e6e, 0xbfa10003,
-       0xbe804ec3, 0x816ec16e,
-       0xbfa0fffb, 0xf4601bbb,
-       0xf8000040, 0xbfc70000,
-       0xb96ef81a, 0xbefd006f,
-       0xbefe0070, 0xbeff0071,
-       0xb979f822, 0xb97b2011,
-       0x857b867b, 0xb97b0191,
-       0x857b827b, 0xb97bba11,
-       0xb973f801, 0xb8ee3b05,
-       0x806e816e, 0xbf0d9972,
-       0xbfa20002, 0x846e896e,
-       0xbfa00001, 0x846e8a6e,
-       0x806eff6e, 0x000001c0,
-       0x806e746e, 0x826f8075,
-       0xf4605c37, 0xf8000010,
-       0xf4605d37, 0xf8000020,
-       0xf4601e77, 0xf8000034,
-       0xbf8a0000, 0x856e9677,
-       0xb96e04a1, 0x856e9577,
-       0xb96e0421, 0x856e8e77,
-       0xb96e3021, 0x8b6dff6d,
-       0x01ffffff, 0x8bfe7e7e,
-       0x8bea6a6a, 0xb97af804,
+       0xbfa10007, 0x936eff6e,
+       0x00070010, 0x8b6e6e6e,
+       0xbfa10003, 0xbe804ec3,
+       0x816ec16e, 0xbfa0fffb,
+       0xf4601bbb, 0xf8000040,
+       0xbfc70000, 0xb96ef81a,
+       0xbefd006f, 0xbefe0070,
+       0xbeff0071, 0xb979f822,
+       0xb97b2011, 0x857b867b,
+       0xb97b0191, 0x857b827b,
+       0xb97bba11, 0xb973f801,
+       0xb8ee3b05, 0x806e816e,
+       0xbf0d9972, 0xbfa20002,
+       0x846e896e, 0xbfa00001,
+       0x846e8a6e, 0x806eff6e,
+       0x000001c0, 0x806e746e,
+       0x826f8075, 0xf4605c37,
+       0xf8000010, 0xf4605d37,
+       0xf8000020, 0xf4601e77,
+       0xf8000034, 0xbf8a0000,
+       0x856e9677, 0xb96e04a1,
+       0x856e9577, 0xb96e0421,
+       0x856e8e77, 0xb96e3021,
+       0x8b6dff6d, 0x01ffffff,
+       0x8bfe7e7e, 0x8bea6a6a,
+       0xb97af804, 0xb8eef802,
+       0xbf0c8b6e, 0xbfa20003,
+       0xbe804fc2, 0xbf94fffe,
+       0xbfa10001, 0xbe804ec4,
+       0xbf94fffc, 0x857a897a,
+       0xb97a0244, 0xbe804a6c,
         0xb8eef802, 0xbf0c8b6e,
         0xbfa20003, 0xbe804fc2,
         0xbf94fffe, 0xbfa10001,
         0xbe804ec4, 0xbf94fffc,
-       0x857a897a, 0xb97a0244,
-       0xbe804a6c, 0xb8eef802,
-       0xbf0c8b6e, 0xbfa20003,
-       0xbe804fc2, 0xbf94fffe,
-       0xbfa10001, 0xbe804ec4,
-       0xbf94fffc, 0xbfb10000,
+       0xbfb10000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
-       0xbf9f0000, 0x00000000,
 };

 static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] =3D {
@@ -5795,7 +5796,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[]=
 =3D {
         0x018c0000, 0x00030000,
         0x807d847d, 0x8070ff70,
         0x00000400, 0xbf0a7b7d,
-       0xbfa2ffe9, 0xbfa0018b,
+       0xbfa2ffe9, 0xbfa0018e,
         0xbef4007e, 0x8b75ff7f,
         0x01ffffff, 0xbef1007f,
         0xb8f20742, 0x84729972,
@@ -5940,67 +5941,68 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex=
[] =3D {
         0xb96ef812, 0xf4601bbb,
         0xf8000030, 0xbf8a0000,
         0xb96ef813, 0x8b6eff7f,
-       0x04000000, 0xbfa10022,
+       0x04000000, 0xbfa10024,
         0xf4601bbb, 0xf8000038,
         0xbf8a0000, 0xbf0d806e,
-       0xbfa1001d, 0x856e906e,
-       0x8b6e6e6e, 0xbfa10003,
-       0xbe804ec1, 0x816ec16e,
-       0xbfa0fffb, 0xbef800ff,
-       0x00000080, 0xbefd0081,
-       0xf4601bbb, 0xf0000000,
-       0xbfc70000, 0x80788478,
-       0x937eff6e, 0x00070004,
-       0x847e907e, 0x8c7d7e7d,
-       0xbe80517d, 0x917dff7d,
-       0x007f0000, 0x856e906e,
+       0xbfa1001f, 0x936eff6e,
+       0x00070010, 0x8b6e6e6e,
+       0xbfa10003, 0xbe804ec1,
+       0x816ec16e, 0xbfa0fffb,
+       0xbef800ff, 0x00000080,
+       0xbefd0081, 0xf4601bbb,
+       0xf0000000, 0xbfc70000,
+       0x80788478, 0x937eff6e,
+       0x00070004, 0x847e907e,
+       0x8c7d7e7d, 0xbe80517d,
+       0x917dff7d, 0x007f0000,
+       0x936eff6e, 0x00070010,
         0x8b6e6e6e, 0xbfa10003,
         0xbe804e7d, 0x816ec16e,
         0xbfa0fffb, 0x807d817d,
-       0xbf08907d, 0xbfa1ffec,
+       0xbf08907d, 0xbfa1ffeb,
         0xf4601bbb, 0xf800003c,
         0xbfc70000, 0xbf0d806e,
-       0xbfa1000c, 0xbf0d9a7f,
+       0xbfa1000d, 0xbf0d9a7f,
         0xbfa10002, 0xbf068180,
         0xbe804fc4, 0xbf94fffc,
-       0xbfa10006, 0x856e906e,
-       0x8b6e6e6e, 0xbfa10003,
-       0xbe804ec3, 0x816ec16e,
-       0xbfa0fffb, 0xf4601bbb,
-       0xf8000040, 0xbfc70000,
-       0xb96ef81a, 0xbefd006f,
-       0xbefe0070, 0xbeff0071,
-       0xb979f822, 0xb97b2011,
-       0x857b867b, 0xb97b0191,
-       0x857b827b, 0xb97bba11,
-       0xb973f801, 0xb8ee3b05,
-       0x806e816e, 0xbf0d9972,
-       0xbfa20002, 0x846e896e,
-       0xbfa00001, 0x846e8a6e,
-       0x806eff6e, 0x000001c0,
-       0x806e746e, 0x826f8075,
-       0xf4605c37, 0xf8000010,
-       0xf4605d37, 0xf8000020,
-       0xf4601e77, 0xf8000034,
-       0xbf8a0000, 0x856e9677,
-       0xb96e04a1, 0x856e9577,
-       0xb96e0421, 0x856e8e77,
-       0xb96e3021, 0x8b6dff6d,
-       0x01ffffff, 0x8bfe7e7e,
-       0x8bea6a6a, 0xb97af804,
+       0xbfa10007, 0x936eff6e,
+       0x00070010, 0x8b6e6e6e,
+       0xbfa10003, 0xbe804ec3,
+       0x816ec16e, 0xbfa0fffb,
+       0xf4601bbb, 0xf8000040,
+       0xbfc70000, 0xb96ef81a,
+       0xbefd006f, 0xbefe0070,
+       0xbeff0071, 0xb979f822,
+       0xb97b2011, 0x857b867b,
+       0xb97b0191, 0x857b827b,
+       0xb97bba11, 0xb973f801,
+       0xb8ee3b05, 0x806e816e,
+       0xbf0d9972, 0xbfa20002,
+       0x846e896e, 0xbfa00001,
+       0x846e8a6e, 0x806eff6e,
+       0x000001c0, 0x806e746e,
+       0x826f8075, 0xf4605c37,
+       0xf8000010, 0xf4605d37,
+       0xf8000020, 0xf4601e77,
+       0xf8000034, 0xbf8a0000,
+       0x856e9677, 0xb96e04a1,
+       0x856e9577, 0xb96e0421,
+       0x856e8e77, 0xb96e3021,
+       0x8b6dff6d, 0x01ffffff,
+       0x8bfe7e7e, 0x8bea6a6a,
+       0xb97af804, 0xb8eef802,
+       0xbf0c8b6e, 0xbfa20003,
+       0xbe804fc2, 0xbf94fffe,
+       0xbfa10001, 0xbe804ec4,
+       0xbf94fffc, 0x857a897a,
+       0xb97a0244, 0xbe804a6c,
         0xb8eef802, 0xbf0c8b6e,
         0xbfa20003, 0xbe804fc2,
         0xbf94fffe, 0xbfa10001,
         0xbe804ec4, 0xbf94fffc,
-       0x857a897a, 0xb97a0244,
-       0xbe804a6c, 0xb8eef802,
-       0xbf0c8b6e, 0xbfa20003,
-       0xbe804fc2, 0xbf94fffe,
-       0xbfa10001, 0xbe804ec4,
-       0xbf94fffc, 0xbfb10000,
+       0xbfb10000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
         0xbf9f0000, 0xbf9f0000,
-       0xbf9f0000, 0x00000000,
 };

 static const uint32_t cwsr_trap_gfx13_hex[] =3D {
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drive=
rs/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
index 89844d08f3ce2..132e1a3e31633 100644
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
@@ -1504,7 +1504,7 @@ end

 function restore_barrier_signal_count(barrier_id)
         // extract the saved signal count from s_restore_tmp
-       s_lshr_b32      s_restore_tmp, s_restore_tmp, BARRIER_STATE_SIGNAL_=
OFFSET
+       s_bfe_u32       s_restore_tmp, s_restore_tmp, (BARRIER_STATE_SIGNAL=
_OFFSET | (BARRIER_STATE_SIGNAL_SIZE << 0x10))

         // We need to call s_barrier_signal repeatedly to restore the sign=
al count
         // of the group/cluster barrier. The member count is already initi=
alized.

base-commit: ff405215a086cc71f124f37275ff30737d30fcac
--
2.53.0


--_000_CH1PR12MB9598C51A3AA55055EA913C139A552CH1PR12MB9598namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div>
<div style=3D"font-family: Calibri; text-align: left; color: rgb(0, 0, 255)=
; margin-left: 5pt; font-size: 10pt;">
AMD General</div>
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Hi Lancelot,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Thanks for the patch. LGTM, approving!</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
BR,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Vladimir</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Reviewed-by: Vladimir Indic &lt;vladimir.indic@amd.com&gt;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Six, Lancelot &lt;Lan=
celot.Six@amd.com&gt;<br>
<b>Sent:</b> Tuesday, December 8, 2026 8:52 PM<br>
<b>To:</b> amd-gfx@lists.freedesktop.org &lt;amd-gfx@lists.freedesktop.org&=
gt;<br>
<b>Cc:</b> Six, Lancelot &lt;Lancelot.Six@amd.com&gt;; Ahmadi, Mohina &lt;M=
ohina.Ahmadi@amd.com&gt;; Indic, Vladimir &lt;Vladimir.Indic@amd.com&gt;; C=
ornwall, Jay &lt;Jay.Cornwall@amd.com&gt;<br>
<b>Subject:</b> [PATCH v2 1/2] drm/amdkfd: fix gfx12.1 trap handler restore=
 barrier</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">In &quot;function restore_barrier_signal_count&quo=
t;, the trap handler restores<br>
the barrier signal count stored in s_restore_tmp.&nbsp; The trap handler<br=
>
takes the top 16 bits of the register but the signal count is only 7<br>
bits wide (bits 22:16).&nbsp; Any data in the bits above cause the trap<br>
handler to signal the barrier too many times, corrupting the barrier<br>
state.<br>
<br>
Fix by only extracting the correct bits out of s_restore_tmp.&nbsp; On gfx1=
2,<br>
bits above the signal count are always 0, but for consistency this<br>
change applies to both gfx12 and gfx12.1.<br>
<br>
v2: - Add appropriate Signed-off-by tags<br>
&nbsp;&nbsp;&nbsp; - Extent the patch mesage to explain that the change aff=
ects gfx12<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for consistency but has no impact there<br>
<br>
Signed-off-by: Lancelot SIX &lt;lancelot.six@amd.com&gt;<br>
Co-developed-by: Mohina Ahmadi &lt;Mohina.Ahmadi@amd.com&gt;<br>
Signed-off-by: Mohina Ahmadi &lt;Mohina.Ahmadi@amd.com&gt;<br>
Cc: Vladimir Indic &lt;vladimir.indic@amd.com&gt;<br>
Cc: Jay Cornwall &lt;jay.cornwall@amd.com&gt;<br>
---<br>
&nbsp;.../gpu/drm/amd/amdkfd/cwsr_trap_handler.h&nbsp;&nbsp;&nbsp; | 242 ++=
+++++++---------<br>
&nbsp;.../amd/amdkfd/cwsr_trap_handler_gfx12.asm&nbsp;&nbsp;&nbsp; |&nbsp;&=
nbsp; 2 +-<br>
&nbsp;2 files changed, 123 insertions(+), 121 deletions(-)<br>
<br>
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h b/drivers/gpu/d=
rm/amd/amdkfd/cwsr_trap_handler.h<br>
index 354eb20d9cbcc..9e4889f4ffbe9 100644<br>
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h<br>
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h<br>
@@ -3943,7 +3943,7 @@ static const uint32_t cwsr_trap_gfx12_hex[] =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00030000, 0x807d847d,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8070ff70, 0x00000400,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0a7b7d, 0xbfa2ffe9,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0014c, 0xbef4007e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0014d, 0xbef4007e,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b75ff7f, 0x0000ffff,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef1007f, 0xb8f20742,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x84729972, 0x8b6eff7f,<br=
>
@@ -4084,36 +4084,36 @@ static const uint32_t cwsr_trap_gfx12_hex[] =3D {<b=
r>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef812, 0xf4601bbb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000030, 0xbf8a0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef813, 0x8b6eff7f,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa1000b,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa1000c,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000038,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0xbf0d806e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10006, 0x856e906e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec1, 0x816ec16e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0xbefd006f,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefe0070, 0xbeff0071,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b2011, 0x857b867b,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b0191, 0x857b827b,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97bba11, 0xb973f801,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8ee3b05, 0x806e816e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d9972, 0xbfa20002,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e896e, 0xbfa00001,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e8a6e, 0x806eff6e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00000240, 0x806e746e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x826f8075, 0xf4605c37,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000010, 0xf4605d37,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000020, 0xf4601e77,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000034, 0xbf8a0000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6dff6d, 0x0000ffff,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bfe7e7e, 0x8bea6a6a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x936eff77, 0x0002001a,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef81a, 0xb97af804,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10007, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec1,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd006f, 0xbefe0070,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbeff0071, 0xb97b2011,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b867b, 0xb97b0191,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b827b, 0xb97bba11,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb973f801, 0xb8ee3b05,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e816e, 0xbf0d9972,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20002, 0x846e896e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa00001, 0x846e8a6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806eff6e, 0x00000240,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e746e, 0x826f8075,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605c37, 0xf8000010,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605d37, 0xf8000020,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601e77, 0xf8000034,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0x8b6dff6d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x0000ffff, 0x8bfe7e7e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bea6a6a, 0x936eff77,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x0002001a, 0xb96ef81a,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97af804, 0xbe804ec2,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffe, 0xbe804a6c,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec2, 0xbf94fffe,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804a6c, 0xbe804ec2,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffe, 0xbfb10000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfb10000, 0xbf9f0000,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0x00000000,<br>
&nbsp;};<br>
&nbsp;<br>
&nbsp;static const uint32_t cwsr_trap_gfx9_5_0_hex[] =3D {<br>
@@ -5098,7 +5098,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex[]=
 =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x018c0000, 0x00030000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x807d847d, 0x8070ff70,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00000400, 0xbf0a7b7d,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa0018b,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa0018e,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef4007e, 0x8b75ff7f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0xbef1007f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8f20742, 0x84729972,<br=
>
@@ -5243,67 +5243,68 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_0_hex=
[] =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef812, 0xf4601bbb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000030, 0xbf8a0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef813, 0x8b6eff7f,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10022,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10024,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000038,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0xbf0d806e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1001d, 0x856e906e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec1, 0x816ec16e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0xbef800ff,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00000080, 0xbefd0081,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf0000000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0x80788478,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x937eff6e, 0x00070004,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x847e907e, 0x8c7d7e7d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe80517d, 0x917dff7d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x007f0000, 0x856e906e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1001f, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec1,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef800ff, 0x00000080,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd0081, 0xf4601bbb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf0000000, 0xbfc70000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x80788478, 0x937eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070004, 0x847e907e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8c7d7e7d, 0xbe80517d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x917dff7d, 0x007f0000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x936eff6e, 0x00070010,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804e7d, 0x816ec16e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0x807d817d,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08907d, 0xbfa1ffec,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08907d, 0xbfa1ffeb,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf800003c,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xbf0d806e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1000c, 0xbf0d9a7f,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1000d, 0xbf0d9a7f,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10002, 0xbf068180,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc4, 0xbf94fffc,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10006, 0x856e906e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec3, 0x816ec16e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0xf4601bbb,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000040, 0xbfc70000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef81a, 0xbefd006f,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefe0070, 0xbeff0071,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb979f822, 0xb97b2011,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b867b, 0xb97b0191,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b827b, 0xb97bba11,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb973f801, 0xb8ee3b05,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e816e, 0xbf0d9972,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20002, 0x846e896e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa00001, 0x846e8a6e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806eff6e, 0x000001c0,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e746e, 0x826f8075,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605c37, 0xf8000010,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605d37, 0xf8000020,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601e77, 0xf8000034,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0x856e9677,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e04a1, 0x856e9577,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e0421, 0x856e8e77,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e3021, 0x8b6dff6d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0x8bfe7e7e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bea6a6a, 0xb97af804,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10007, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec3,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000040,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xb96ef81a,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd006f, 0xbefe0070,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbeff0071, 0xb979f822,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b2011, 0x857b867b,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b0191, 0x857b827b,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97bba11, 0xb973f801,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8ee3b05, 0x806e816e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d9972, 0xbfa20002,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e896e, 0xbfa00001,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e8a6e, 0x806eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x000001c0, 0x806e746e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x826f8075, 0xf4605c37,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000010, 0xf4605d37,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000020, 0xf4601e77,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000034, 0xbf8a0000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9677, 0xb96e04a1,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9577, 0xb96e0421,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e8e77, 0xb96e3021,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6dff6d, 0x01ffffff,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bfe7e7e, 0x8bea6a6a,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97af804, 0xb8eef802,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0x857a897a,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97a0244, 0xbe804a6c,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8eef802, 0xbf0c8b6e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20003, 0xbe804fc2,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffe, 0xbfa10001,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec4, 0xbf94fffc,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857a897a, 0xb97a0244,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804a6c, 0xb8eef802,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0xbfb10000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfb10000, 0xbf9f0000,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0x00000000,<br>
&nbsp;};<br>
&nbsp;<br>
&nbsp;static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[] =3D {<br>
@@ -5795,7 +5796,7 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex[]=
 =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x018c0000, 0x00030000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x807d847d, 0x8070ff70,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00000400, 0xbf0a7b7d,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa0018b,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa2ffe9, 0xbfa0018e,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef4007e, 0x8b75ff7f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0xbef1007f,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8f20742, 0x84729972,<br=
>
@@ -5940,67 +5941,68 @@ static const uint32_t cwsr_trap_gfx12_1_0_rev_1_hex=
[] =3D {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef812, 0xf4601bbb,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000030, 0xbf8a0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef813, 0x8b6eff7f,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10022,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x04000000, 0xbfa10024,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000038,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0xbf0d806e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1001d, 0x856e906e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec1, 0x816ec16e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0xbef800ff,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00000080, 0xbefd0081,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf0000000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0x80788478,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x937eff6e, 0x00070004,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x847e907e, 0x8c7d7e7d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe80517d, 0x917dff7d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x007f0000, 0x856e906e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1001f, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec1,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbef800ff, 0x00000080,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd0081, 0xf4601bbb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf0000000, 0xbfc70000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x80788478, 0x937eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070004, 0x847e907e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8c7d7e7d, 0xbe80517d,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x917dff7d, 0x007f0000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x936eff6e, 0x00070010,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804e7d, 0x816ec16e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0x807d817d,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08907d, 0xbfa1ffec,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf08907d, 0xbfa1ffeb,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf800003c,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xbf0d806e,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1000c, 0xbf0d9a7f,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa1000d, 0xbf0d9a7f,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10002, 0xbf068180,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc4, 0xbf94fffc,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10006, 0x856e906e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6e6e6e, 0xbfa10003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec3, 0x816ec16e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa0fffb, 0xf4601bbb,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000040, 0xbfc70000,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96ef81a, 0xbefd006f,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefe0070, 0xbeff0071,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb979f822, 0xb97b2011,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b867b, 0xb97b0191,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857b827b, 0xb97bba11,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb973f801, 0xb8ee3b05,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e816e, 0xbf0d9972,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20002, 0x846e896e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa00001, 0x846e8a6e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806eff6e, 0x000001c0,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x806e746e, 0x826f8075,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605c37, 0xf8000010,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4605d37, 0xf8000020,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601e77, 0xf8000034,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf8a0000, 0x856e9677,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e04a1, 0x856e9577,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e0421, 0x856e8e77,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb96e3021, 0x8b6dff6d,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x01ffffff, 0x8bfe7e7e,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bea6a6a, 0xb97af804,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10007, 0x936eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x00070010, 0x8b6e6e6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10003, 0xbe804ec3,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x816ec16e, 0xbfa0fffb,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf4601bbb, 0xf8000040,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfc70000, 0xb96ef81a,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbefd006f, 0xbefe0070,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbeff0071, 0xb979f822,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b2011, 0x857b867b,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97b0191, 0x857b827b,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97bba11, 0xb973f801,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8ee3b05, 0x806e816e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0d9972, 0xbfa20002,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e896e, 0xbfa00001,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x846e8a6e, 0x806eff6e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x000001c0, 0x806e746e,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x826f8075, 0xf4605c37,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000010, 0xf4605d37,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000020, 0xf4601e77,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xf8000034, 0xbf8a0000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9677, 0xb96e04a1,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e9577, 0xb96e0421,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x856e8e77, 0xb96e3021,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8b6dff6d, 0x01ffffff,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x8bfe7e7e, 0x8bea6a6a,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97af804, 0xb8eef802,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0x857a897a,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb97a0244, 0xbe804a6c,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xb8eef802, 0xbf0c8b6e,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa20003, 0xbe804fc2,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffe, 0xbfa10001,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804ec4, 0xbf94fffc,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0x857a897a, 0xb97a0244,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804a6c, 0xb8eef802,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf0c8b6e, 0xbfa20003,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbe804fc2, 0xbf94fffe,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfa10001, 0xbe804ec4,<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf94fffc, 0xbfb10000,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbfb10000, 0xbf9f0000,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0xbf9f0000,<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0xbf9f0000, 0x00000000,<br>
&nbsp;};<br>
&nbsp;<br>
&nbsp;static const uint32_t cwsr_trap_gfx13_hex[] =3D {<br>
diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/drive=
rs/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm<br>
index 89844d08f3ce2..132e1a3e31633 100644<br>
--- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm<br>
+++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm<br>
@@ -1504,7 +1504,7 @@ end<br>
&nbsp;<br>
&nbsp;function restore_barrier_signal_count(barrier_id)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // extract the saved signa=
l count from s_restore_tmp<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_lshr_b32&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; s_restore_tmp, s_restore_tmp, BARRIER_STATE_SIGNAL_OFFSET<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; s_bfe_u32&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp; s_restore_tmp, s_restore_tmp, (BARRIER_STATE_SIGNAL_OFFSET | (BARR=
IER_STATE_SIGNAL_SIZE &lt;&lt; 0x10))<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // We need to call s_barri=
er_signal repeatedly to restore the signal count<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; // of the group/cluster ba=
rrier. The member count is already initialized.<br>
<br>
base-commit: ff405215a086cc71f124f37275ff30737d30fcac<br>
-- <br>
2.53.0<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_CH1PR12MB9598C51A3AA55055EA913C139A552CH1PR12MB9598namp_--
