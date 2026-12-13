Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E62606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.etsu.edu header.i=@mail.etsu.edu header.a=rsa-sha256 header.s=selector2 header.b=JjP8NDCv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3606210F660;
	Mon, 14 Dec 2026 13:55:23 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11020086.outbound.protection.outlook.com [52.101.85.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 109B010E7A9;
 Sun, 13 Dec 2026 17:39:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNUhnCmJd4Ti5/jwKGBbCOzoY2YGkGWyVJShJyA0zVdjILGjyjnpR7LcRXkuyk4H5UipvTAhsFrQCh4uEFhyeCu/EgVEHQv1xxto3LNopnl63RfUQD/cu5xEdayh2Hit+DprDmbY9mPAPTNyIJU7cubcY+3YSY0u+D2g4LoIbwmlb5Puv+CPxvG6OKJdv+gtdalZvUNKRD7EQkcT2YmYN8Hp1e5Mymx1wWCiwHhMVUn6jEdQ+isVokfsIVUMkH8H4aIaN4s9T0C3g8vev9IV/tQxvMljvPygfobEmpW0oSA5MUyO8g8+yJnGs1A8HWrClcXaFXqA+37ivRF5rnvpmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RW5Q2l0bWHsCCCoRiv8SiQD98JP+1iBRsOT9OdDelrY=;
 b=dAmYgFS9gInqgu5yLfbkfKKoZ3hsotKf5w1tMFfzyw+RSKWemAEK34v4ZNVJOfwq+xptsFMb1bTi87l+3aAzgmBkxopNYoQCDj84ixWDOOv/q1ilhEpllD0lg1MnhqU5XCjRHj3NhOKPpTlkXrgsiQPiZDB7MKmbZ/53nxI8AWEkTk+HymmnlfoohORpBbhUUry6ykNAu2okvNozPvMDj91mShq8KH0VAl/ag05pNuaG7BEE6PgboGsa+K7hyJI8NXxn6wQpIB6PogORYbgOpNBTyYWNlgq8raN6nJpSSjT+jUpY6n8lk2Bge52FmpVA4bZyROpv7CSVqMV10XUbRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.etsu.edu; dmarc=pass action=none
 header.from=mail.etsu.edu; dkim=pass header.d=mail.etsu.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.etsu.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RW5Q2l0bWHsCCCoRiv8SiQD98JP+1iBRsOT9OdDelrY=;
 b=JjP8NDCvwSzf7LixXQueHBShNItRAYhd3/qSdc5QKHojj98MrxMHdQN7COYePvnvVJ1aLbxfgKwSE+YLJyEatl+l9nGRcl56c8JGacRucXCGMbREC3Rg53ju78RRjIMIyG5WdBWWnKESe06ibacLhCx/hqaOBLNs2wnwO1vuRopnHyUZa82XCfR+Qtomr3CxeSRfq4gswE8cdzjL0bsCwJm0z5Vkm9cfVS0Fb5m5Xh8Jk7KGZJkAfsKGvYAn4aBFWd7r9imbZHsZekfXss8QI9Qh0g1G1Lj4RSK0sW0Ef8TsW/HW9RYvheqf3/vfKpoGHr7+V198HLDXlwFlIQXFAQ==
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:24f::13)
 by CO1P222MB0387.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:15e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 17:39:46 +0000
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab]) by EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab%5]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 17:39:44 +0000
From: "Horne, Joshua David" <HORNEJD@mail.etsu.edu>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher
 <alexander.deucher@amd.com>, =?iso-8859-1?Q?Christian_K=F6nig?=
 <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, Mario
 Kleiner <mario.kleiner.de@gmail.com>, "Horne, Joshua David"
 <HORNEJD@mail.etsu.edu>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH 1/2] drm/amd/display: stop advertising fp16 on DCE 11.0
Thread-Topic: [PATCH 1/2] drm/amd/display: stop advertising fp16 on DCE 11.0
Thread-Index: AQHdiyjwgE6lC8cj5ESjcYwX/taJBA==
Date: Sun, 13 Dec 2026 17:39:44 +0000
Message-ID: <EA2P222MB0664A2827514470B6ABB0BCBE0512@EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM>
References: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
 <20261212-dce11-64bpp-v1-1-ffb9ccb42dd4@etsu.edu>
In-Reply-To: <20261212-dce11-64bpp-v1-1-ffb9ccb42dd4@etsu.edu>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.etsu.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA2P222MB0664:EE_|CO1P222MB0387:EE_
x-ms-office365-filtering-correlation-id: ae12dbb3-7d5a-449d-f97a-08df59401338
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|786006|376014|7416014|18002099003|22082099003|38070700021|921020|10067099003|261022075727099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: M5D5Uog0Zxu5OLBXgRxVoHvCAmeX/xY4JApmSPBNcPb7jl+VYkMqDXELiShPkRTe73F31b/eS2LdxiNEURPoOhm0ieA8PGkFKQVmE2LaC3jzI4FT05+bX9FEtwkFXq/7UAtFwoCMGVZ1a/ukkQh/n1il3oaWmZ7JLsDQnYh0lbBSVRNXmyJZ3BRKXTpvP59Cc8ZotZYMd3qoOgW7Lzg8IkPkyMYAvAmdS+yXP3LkGODmaq5enxWRNn2wxyT13Pgyd0wGQyBZtmijwXwF4t5Z1oMBC0jCBlga5ko4kj1ZAQVmxGyuWeoW7he6WDq1QQu/vGlHs9GTkYy9yzkyfFQqpqG0keNnA2FIir1Cn3vlVQ4pNTxsUugCaJnQBW8w7RIk5IZDf8jNN7ktvzpcsa+5MlR5oAmWPozdjDkhWCjfeT+WubPQ3/q5TTsgbZ+MFE62xLEYT7ieThUx8zBCpefmcoJEb6WFJrhKX4IpeWDcGqIAjBIV4IHlzic+yYkh1d5iVrzmQ0FwVmVRKwjskhJHZ6WNHgyzcduDWs9CkrlmUHy0S4mf7rpkT+BU/yxeR6epwPlIjiSQxuSAzJQuf/5r9FfA7DqG6quDPSyf5t6KzvhILlUlSMFiVyHxmtvBElRz0ektm8EfZ0DhMWAM6y3XkNnA40lD+Bd+IVhb6d5GY+6V3mi6Zw2rzcJ1fOm/VzwH
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(786006)(376014)(7416014)(18002099003)(22082099003)(38070700021)(921020)(10067099003)(261022075727099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?6xlTeTJ4SIBiEjRyMhjpJUsUgXU4JFxee1uCjR69LsVyJEe0goWzQFKvdV?=
 =?iso-8859-1?Q?MmRq5LlcqRZr2LckaqKCJPYqzg19SKGavcojCEykL4y5EMcHcrfFVE2xEI?=
 =?iso-8859-1?Q?MAgp5AZqVopB7ovA3QVolxSdfdq6gOzhPNa65wXl49VweDf/TYFeiqflUp?=
 =?iso-8859-1?Q?F/DGXt3BSfq3dRp2lvUqmQJAO7eujnTHLMQE2xDf1tbcx+GKQXqQB4QtHW?=
 =?iso-8859-1?Q?mZvBdBUdWNpcWXqn5uHbH/cGskUv6g252g/48Rph6gxrheJsuLXqEkhtSs?=
 =?iso-8859-1?Q?ImSJrobjbxyNK7EHc9NInPFzwnPQgcjJegE2XGX3ydna3nLguLi4G19YeN?=
 =?iso-8859-1?Q?1IC1GDHca3dXZSw6RkUhCQt0IYsHPW4MvcuNWNDp0qufbF0HO818bxICDZ?=
 =?iso-8859-1?Q?hUuU85pZ0XLO3J+Bk78Abmmt5PEiFZjvKFms/ZbjK1SXiWGqCT7bi1TMB1?=
 =?iso-8859-1?Q?KJdtGCbjwZCK/CJxEOPhiwaowLi4jrR0oLan8G50hItfeGgJW9Hx9YClMF?=
 =?iso-8859-1?Q?5/28rATR0y+Kl/gWRfRjCVm/X6ULx7UEVA8wklTDSBKwli8SZSwypAcw7j?=
 =?iso-8859-1?Q?Kq41B+PGTcUKTfknmu8JV9sj+LfBFxO4HFoMYzWi7+WLfLBhLiJZEoJDVu?=
 =?iso-8859-1?Q?Z82zkh5ZFy2I5aKJYnGgeMmWMI3d5JJIHEjXDWsu1u7BV+BvPpxOnru2cc?=
 =?iso-8859-1?Q?iIi/805mN4ljFxIzrgt5/+/eDY4vWBVB1VAvj+wb88k7nycJlEVE8BoLXz?=
 =?iso-8859-1?Q?Kovx5Y4SCIPH1mpiv2fAq8faEKJ8AyB6EfCTUKD400owzBRC3sQHXMUlZE?=
 =?iso-8859-1?Q?K/gaGNp2BRyFxAakPSTSSAVKX7+0X4HnMLfYjbpFW8zo81KcsMm/F3AbYI?=
 =?iso-8859-1?Q?HTkwQ6Oc28RljrCZEBR0Rbv+PH1uZy0GoJzgIWUmUCNTxsnBUJoQ7z5hT2?=
 =?iso-8859-1?Q?NpAFvvbeqy8eP2DnFpGMlaeKLUUlF3Yr1pvOUHo5/X36SScsuZyv9bZXyO?=
 =?iso-8859-1?Q?azaGoskQU+T+tRbnf28qyJL/he/aIX+dEEYSvCCf3d/2FzuMJa3DgDOX+r?=
 =?iso-8859-1?Q?PGktEmNc2W9WpOAw4QSkMUbZi2soBP5/C0baDlknEe7saAkjLbHA+cIybf?=
 =?iso-8859-1?Q?aAwtkJBmlWiZonRO+m3xAIZmDe4oium3tLLXWEA77qOYlxulu8036Kig7W?=
 =?iso-8859-1?Q?sCwTvHWCHKhV7XZHva+1mZ5zhvGbClNwcIBBPE9e2rueu4Vd16TYMS9D+i?=
 =?iso-8859-1?Q?wD9vFYmL8saOPfpS6VX7+60VaLaT8wiFKgy9agge0hbYnr1gc4rcHfuEmT?=
 =?iso-8859-1?Q?20hSana2cU/2zLuQjuA5RP1WcxT5MIQqLmzsLD8yfLVE0LRz9fdx+MSq/C?=
 =?iso-8859-1?Q?sqrQ9NDeP05M7boBO5sfxvfYxs69NcocJkWXn+MimDTJesFPRbuhfiT0pi?=
 =?iso-8859-1?Q?RPnvHACc+iUbRiqC4Zbw91YaHYnhMGy2opHb2TbOIHWcOM5yygrl9MWP3s?=
 =?iso-8859-1?Q?OvE9rhS970Rh5aMXyNdwwhwF+F3kWxGCv0TJB9w2OhoI+MPUoGolPynSzB?=
 =?iso-8859-1?Q?/EvchWNetrdoq3vxda78FY77L5GRZ9w1EwTJ2uUKxWG8lS7A6bb3qRRd22?=
 =?iso-8859-1?Q?tvwHYFwz7wv+6XFF5QpiXunshC6euszJ/RwP4kL6NIUhHX4C5RdSv9y8DS?=
 =?iso-8859-1?Q?xPXokUdTHtFa/m7mxV+0in5vvBGodStLcQG8lBu5/y0QdFTAAHGgYEcURt?=
 =?iso-8859-1?Q?TC+1JX1Fme3Q0FTmD7as1qKHT12dP1rAY0eUrxzlKfUnXc?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: mail.etsu.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ae12dbb3-7d5a-449d-f97a-08df59401338
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:39:44.4882 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 962441d5-5055-4349-bad3-baec43c3d741
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gh9UzPaHpEjaeTYdQJGebXcyLVHYIq8Ybrs77miB/G6N5Gcee2N+/foNWwIj7gQu8QfGiONxmCG0RZ9E4/c6EQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1P222MB0387
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> eDP panel, a color-bar pattern in DRM_FORMAT_XBGR16161616F is shown as=0A=
> green and black bars, and a gray ramp below it as stripes; in=0A=
> DRM_FORMAT_XRGB16161616F the screen stays black. The same pattern in=0A=
=0A=
The black screen with DRM_FORMAT_XRGB16161616F is not a Carrizo=0A=
limitation. It comes from a missing prescale case in the driver, fixed=0A=
separately here:=0A=
=0A=
https://lore.kernel.org/r/20261212-dce-argb16161616f-v1-1-f52667a5f09c@etsu=
.edu=0A=
=0A=
With that fix, DRM_FORMAT_XRGB16161616F shows the same wrong colors as=0A=
DRM_FORMAT_XBGR16161616F, so the conclusion of this patch stands. The=0A=
same applies to the cover letter. v2 will correct both.=
