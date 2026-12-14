Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99787606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BtgqhW3B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13C9E10EBBA;
	Mon, 14 Dec 2026 14:00:06 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011044.outbound.protection.outlook.com [52.101.52.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9BC110EBBA
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:59:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WhlwY/5YDjQOaww24EiS/gFhzKXqkJF95Ahx6/xaD87hD7ir8taFGQcICcIKW2DyRvJ5HOk7MGQ2KrkATeQhbNAxx4v7sP75vboA8Z/vKWdBl1HeOPtFTp7b+eXMc6FLWs/Nk4QWy3NIbgKlMmNpEiVejOXLlAVSj1TohPkMgVnPweKNfqOKXdDDLvYOHuby0zWhaFE66LCVNlFBKyQVi57dHMULOTN0TpC4dqo7d9e1JKlB4qmosKp1wj4HvvMbLw7MXO752/MFmjpUCYuld97mOx4sSjPzGRvTv5ALwSZnJBLr6nSbssQhpgIGa3+YJBBISwAkqJuZZTWtw71iQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BIaTEg11cDp9QL5MlmG1cre2mU7YFMwWvthZriMt27M=;
 b=GhNCxufHmCfoteemkcd95jnEX212Nvxp2bVYVjZwzAZA362ij2nNwqqw3yK7rPsWRjf6yZBT+ERg7w4u+VvX62Nd1wUOaat1vHB/jg7tkkdZFR7YL/vcd/xet/LNFtbiqJzIHOzG0COKTsbChkOQZkEq/gNHR5tJMfPutEoBh1rWrkY6eGENx7RhwVsSDHBo7ytTihI4wi6q2f++JtzhrSCT9DaZl0yBn1nNLN09LupajjYe1392A8DqaWrpxoDmrCG7h/cb0vIQXz9WheQZ2Z4q8USXq+H4RPJItyxgodIw3ZdFxSPiytp9dXwUNtcOBYJpWqdXRWZvIDfjhQrwzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BIaTEg11cDp9QL5MlmG1cre2mU7YFMwWvthZriMt27M=;
 b=BtgqhW3BFc+2DP4kehYVMGqvJdCW49iWIGjUT8eIRCUf0af9qpIQMLZbO/pYrrTA21wtEr31IfK/P67S/chMWCMv3rLsGCQyM4yDaO26k1/Is7PTPPThh7DBLRrs4ScKCEdIxgStuD9p9eS6B2dYFn1L60GdIybDcZiLl68Hzao=
Received: from DS0PR12MB6534.namprd12.prod.outlook.com (2603:10b6:8:c1::19) by
 DM4PR12MB6109.namprd12.prod.outlook.com (2603:10b6:8:ae::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Mon, 14 Dec 2026 13:59:52 +0000
Received: from DS0PR12MB6534.namprd12.prod.outlook.com
 ([fe80::b2e1:64e5:3b9e:738a]) by DS0PR12MB6534.namprd12.prod.outlook.com
 ([fe80::b2e1:64e5:3b9e:738a%4]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 13:59:52 +0000
From: "Wheeler, Daniel" <Daniel.Wheeler@amd.com>
To: "LIPSKI, IVAN" <IVAN.LIPSKI@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Wentland, Harry" <Harry.Wentland@amd.com>, "Li, Sun peng (Leo)"
 <Sunpeng.Li@amd.com>, "Pillai, Aurabindo" <Aurabindo.Pillai@amd.com>, "Li,
 Roman" <Roman.Li@amd.com>, "Lin, Wayne" <Wayne.Lin@amd.com>, "Chung,
 ChiaHsuan (Tom)" <ChiaHsuan.Chung@amd.com>, "Zuo, Jerry" <Jerry.Zuo@amd.com>, 
 "Wu, Ray" <Ray.Wu@amd.com>, "LIPSKI, IVAN" <IVAN.LIPSKI@amd.com>, "Hung,
 Alex" <Alex.Hung@amd.com>, "Lin, Ping Lei" <PingLei.Lin@amd.com>, "Chen,
 Chen-Yu" <Chen-Yu.Chen@amd.com>
Subject: RE: [PATCH 00/52] DC Patches December 7, 2026
Thread-Topic: [PATCH 00/52] DC Patches December 7, 2026
Thread-Index: AQHdiBCbRr+oBiWDXE+Sc0MbqrD9x7dclgIQ
Date: Mon, 14 Dec 2026 13:59:52 +0000
Message-ID: <DS0PR12MB6534C8CFDAF4E7183F827AEF9C502@DS0PR12MB6534.namprd12.prod.outlook.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
Accept-Language: en-CA, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-14T13:59:16.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR12MB6534:EE_|DM4PR12MB6109:EE_
x-ms-office365-filtering-correlation-id: 2e78c499-6644-440e-1857-08df59ea86aa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261022113327099003|261022075727099003|261021135927099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info: fFy+Ejvp4SxxQ1tQL4qHtmS8s5Jzm8DwlrnLqD5VBp2MX7VGyCszU5Pea6R5VS0Q1gR/eXaWaLyWLWWreiTHrtxDBm8whOiYpaqKsizrX+npssOjY+gR2MYpfcyg1TBlDfqaDzncL08MGKBs16Aql2mc4+oGslOe0W+rli7RcM688v2PZ+uwBr07NrA/G5tPY3pBzyEosQ7nCSYplBr6Qibeq+9MP1oZT9yjW6v7pHQSyu8CsifKJWpP7smKhFmPQ2e8Ix7xy1Ws4UzWLirkiHTC9diKtFx64RSxewxvldm//CXWQXDldSz/6ZAzy7OcAVH4SmS+KAz7HJ2uP1lvtA0R7Kg7tkCU0xs+5KTKvH5ppnhBbLht6dWZ/mrOIvGRppo4PSdLsnxxsTx8ZoEcr/X2n6cjh4ZAiXp7WVuDxDg10/dx+O/9pK9oMtIiKAiA5gHrSZMmUyhByM18E8KGJWumXRfxYZ3BYmiB/nMkeIz+QAeng/5U4zvhRpsoHbIuLPUAvJwY1qvi8Jwdhka/UvjLQRQlfjvoVDJh/JzDSM4xlhqGNHcHo7jAesV8iXca2lEpE/v7ylwbyxhfBtNej8K8McUCiM9dBHdFUD9WMl1Q1kTbJysOPyGZUWRfuN+FftssPqd+cZVGtmVPDcP8ju0Fr7/lRsm49vTaHy1HQsIPguNvhOTWu7UjpJm9RlgX5g0GBAWx0keK+DGbmyCL0w==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6534.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022113327099003)(261022075727099003)(261021135927099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?PJa+u/Rdc4P+vWTq2oloZJIWledLHjRHnEBjSPTfT6Cn/5iz9rJuhvKNNy?=
 =?iso-8859-1?Q?Aw9gkLloAeQb0wtOHQmvshLT2vMJJQPGMiZK1ou77Xhota/dIZM6VWSQLs?=
 =?iso-8859-1?Q?ba6vDoiSXLzZCHOZ5zFn9EbiLP0/7UQDbGKod5tZ1zdN5BoDc+7o5t9fQi?=
 =?iso-8859-1?Q?0iNCANtBsYcPFoNOKhNnFehyKEw2FlETYb9t9wqZdQxV6WzcFDoczukJdP?=
 =?iso-8859-1?Q?vmXZrXzyfwQR1WED5NiaxI6UDBJcAigWa6b9p+42Q5qmvL8YguOmpnQXRq?=
 =?iso-8859-1?Q?t998Rtvu4t1ZuevFQsJnLPbVw3+5vO09w3N+rGscqE+CD6rpL5qCUQymH7?=
 =?iso-8859-1?Q?EfD2Wo0pO25+j4ptuRWz0ljc5AvB2AAOX6qapB580ITO9DfzuFbXh8BqH0?=
 =?iso-8859-1?Q?/Pz7bcBHkrYVj6Xy+Wc9v3xVRuoSBFPGpqk72x8KUzaZJ3NHDFiV6e9WMm?=
 =?iso-8859-1?Q?sEcrtDB0vaMGiTsjpE/Q2WjCRh7VVVUTX+vT+rIR4he7vpvscjIhxcTIFc?=
 =?iso-8859-1?Q?GKcGYXjO3Y9mHCwLsI+p839kkDY8aO0nzxr4LaC+v3u6qKLILxlcHq4UBY?=
 =?iso-8859-1?Q?FbA/TGDdGhVoWiaCEY+2NIbTtDYjAeFX8o/8KBkPv9SwGXCLZl2/E/1CT4?=
 =?iso-8859-1?Q?IdK85Y5zCY9Kk0QZSy9+46w49vULIYl882P5h812f0/PtdEGvDVgoQZlBa?=
 =?iso-8859-1?Q?LW/YzX7FPc5eIHqiMvZApmwcxGGnH4c3H6X1OZHBjrJK3CFSf0EEPIptnz?=
 =?iso-8859-1?Q?VESHO7gUW9IwTLL3daE4nsC79Viwv7pW85mlCY9mFItZw7kwSmtDu2GRXT?=
 =?iso-8859-1?Q?GKBPbLDlVQgotM+hOENEeSGVW3dmZEWa7hOPbHipeAwwWxbn2ETJkqcSQ+?=
 =?iso-8859-1?Q?jzjBFNzM4ixzbuyeMSpJwAJr5o83qByRkgAARrEj7Pg2IClaVCC3wczJEC?=
 =?iso-8859-1?Q?UapVu2McUphPk4u4zDYaA9OfffpIt6+ekRCAx5MSksFOsE4xIA5cfPR+Hl?=
 =?iso-8859-1?Q?3V1/tVr/mz9ybVMmexStB/NPPkz8jM295wIPqVsOZJ8mZLr2MxwuwpVoOX?=
 =?iso-8859-1?Q?4d2YNODjPa2Nxw0/9VfxpdEq9vP5n6vEftCP8SNhi8xrnelVgI8pG5AvVL?=
 =?iso-8859-1?Q?J+vCw8DK3iPUgCsBn87n4oE2IGfjC2EQKyYKTo/TSsHbaoj2Ymvgm/JfbN?=
 =?iso-8859-1?Q?f4ks7E0wliUWY0+l+OKM8vD7IlvMOn4ujXO/4gaNVgqUILouQ0MJ/lsAF5?=
 =?iso-8859-1?Q?Tdcsd7ghZ4SMfmLFzGOiFp4Po13ZYV/l0PR454Wt/lSirU3gtf9UvUong3?=
 =?iso-8859-1?Q?+X3kwb/weI9CrBbFUBI83A5HelCXpq/KKhNljepwpuKr3eDq/3y0+CBk1c?=
 =?iso-8859-1?Q?z6a4CK0V1n9ldf7SecZWQR7jVZrBYsxkMm1dC3OtETwYouzLaZ41u3N3Dr?=
 =?iso-8859-1?Q?1YWqti4qZwwzEK6gZvp/Ggt1rTYI3qOdgW6bUlwrVAZ9hhHVvtfvuL4V1T?=
 =?iso-8859-1?Q?SZz4PuDG7O8fZ+t0iS3Z/UvKyam3THzlTJrJKEkz0EalC8vb6kUZOp7FKl?=
 =?iso-8859-1?Q?fSJwUUgAgIVdQnlV318sNlpwPZd1RzxcozSbRRndrfDFjf6qw0Gn4ctbp4?=
 =?iso-8859-1?Q?q4rnz7BzvB8W2sBGOn6fDLNxE7djm7pRKyt9dDHeMeRXkJWZfBu08uF+kk?=
 =?iso-8859-1?Q?CZRmtXrJv4kOYEHy+itV4GTz5CQCKIHa0MsbWmTxMGUXCbxCkzQIoJFIiW?=
 =?iso-8859-1?Q?eBfjCEGxv+BPqUCDe66GsXbjNB9ArHtYPTlZMHYOuoIHlw?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6534.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e78c499-6644-440e-1857-08df59ea86aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 13:59:52.6020 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: STS4l00kHEpVSAqV0o3Y2R0XMgfZS7MXjpo8gxPmN0FgzaP55qF2zTjcufgoSuc7RAYwMbKMyNTwmvLMki185A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6109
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

Hi all,

This week this patchset was tested on 4 systems, two dGPU and two APU based=
, and tested across multiple display and connection types.

APU
        * Single Display eDP -> 1080p 60hz, 1920x1200 165hz, 3840x2400 60hz
        * Single Display DP (SST DSC) -> 4k144hz, 4k240hz
        * Multi display -> eDP + DP/HDMI/USB-C -> 1080p 60hz eDP + 4k 144hz=
, 4k 240hz (Includes USB-C to DP/HDMI adapters)
        * Thunderbolt -> LG Ultrafine 5k
        * MST DSC -> Cable Matters 101075 (DP to 3x DP) with 3x 4k60hz disp=
lays, HP Hook G2 with 2x 4k60hz displays
        * USB 4 -> HP Hook G4, Lenovo Thunderbolt Dock, both with 2x 4k60hz=
 DP and 1x 4k60hz HDMI displays
        * SST PCON -> Club3D CAC-1085 + 1x 4k 144hz, FRL3, at a max resolut=
ion supported by the dongle of 4k 120hz YUV420 12bpc.
        * MST PCON -> 1x 4k 144hz, FRL3, at a max resolution supported by t=
he adapter of 4k 120hz RGB 8bpc.

DGPU
        * Single Display DP (SST DSC) -> 4k144hz, 4k240hz
        * Multiple Display DP -> 4k240hz + 4k144hz
        * MST (Startech MST14DP123DP [DP to 3x DP] and 2x 4k 60hz displays)
        * MST DSC (with Cable Matters 101075 [DP to 3x DP] with 3x 4k60hz d=
isplays)

The testing is a mix of automated and manual tests. Manual testing includes=
 (but is not limited to)
        * Changing display configurations and settings
        * Video/Audio playback
        * Benchmark testing
        * Suspend/Resume testing
        * Feature testing (Freesync, HDCP, etc.)

Automated testing includes (but is not limited to)
        * Script testing (scripts to automate some of the manual checks)
        * IGT testing

The testing is mainly tested on the following displays, but occasionally th=
ere are tests with other displays
        * Samsung G8 Neo 4k240hz
        * Samsung QN55QN95B 4k 120hz
        * Acer XV322QKKV 4k144hz
        * HP U27 4k Wireless 4k60hz
        * LG 27UD58B 4k60hz
        * LG 32UN650WA 4k60hz
        * LG Ultrafine 5k 5k60hz
        * AU Optronics B140HAN01.1 1080p 60hz eDP
        * AU Optronics B160UAN01.J 1920x1200 165hz eDP
        * Samsung ATNA60YV02-0 3840x2400 60Hz OLED eDP


The patchset consists of the amd-staging-drm-next branch (Head commit -> bc=
6130f7111a0eab9beed6d841bda139d66d6a21 -> drm/amd/display: guard NULL secon=
dary pipe in dcn_validate_bandwidth()) with new patches added on top of it.

Tested on Ubuntu 26.04, on Gnome Wayland.

Tested-by: Dan Wheeler <daniel.wheeler@amd.com>

Thank you,

Dan Wheeler
Sr. Technologist | AMD
SW Display
---------------------------------------------------------------------------=
---------------------------------------
1 Commerce Valley Dr E, Thornhill, ON L3T 7X6
amd.com


-----Original Message-----
From: ivan.lipski@amd.com <ivan.lipski@amd.com>
Sent: Wednesday, December 9, 2026 2:04 PM
To: amd-gfx@lists.freedesktop.org
Cc: Wentland, Harry <Harry.Wentland@amd.com>; Li, Sun peng (Leo) <Sunpeng.L=
i@amd.com>; Pillai, Aurabindo <Aurabindo.Pillai@amd.com>; Li, Roman <Roman.=
Li@amd.com>; Lin, Wayne <Wayne.Lin@amd.com>; Chung, ChiaHsuan (Tom) <ChiaHs=
uan.Chung@amd.com>; Zuo, Jerry <Jerry.Zuo@amd.com>; Wheeler, Daniel <Daniel=
.Wheeler@amd.com>; Wu, Ray <Ray.Wu@amd.com>; LIPSKI, IVAN <IVAN.LIPSKI@amd.=
com>; Hung, Alex <Alex.Hung@amd.com>; Lin, Ping Lei <PingLei.Lin@amd.com>; =
Chen, Chen-Yu <Chen-Yu.Chen@amd.com>
Subject: [PATCH 00/52] DC Patches December 7, 2026

From: Ivan Lipski <ivan.lipski@amd.com>

This DC patchset brings improvements in multiple areas. In summary, we high=
light:

- DCN6: Add Alternate + DRR p-state strategies and force disable DPP
  cursor on plane reset
- DC2: Program ODM 4:1 and ODM 2:1 with MPO
- Harden debugfs: validate link rate set index in edp_ilr_write, use
  scnprintf() in dcc_en_bits_read(), test bounds before dereferencing
  in the parser, terminate the write buffer, bound the DMCUB
  tracebuffer by its window and use simple_read_from_buffer() in read
  handlers
- Fix trigger_hpd_mst_set() to skip writeback connectors and end the
  connector list iteration; skip writeback connectors in
  update_phy_id_mapping()
- Fix MST DSC: count free time slots like DRM in increase_dsc_bpp(),
  test DSC fair share on 128b/132b links, offset fairness vars by
  link, compute FRL MST DSC bandwidth in 64 bits, give unallocated
  payloads no old time slots and report failed DSC enable DPCD writes
- Apple XDR display fix
- Skip the EDID test response when no EDID was read
- Clamp brightness to max in convert_brightness_to_user()
- Probes: support windowed average bandwidth probes, disallow P-state
  during measurement and require a stream scope for one-shot probes
- Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE and remove the
  PREPARE_BANDWIDTH block sequence opcode
- Correct pg_status check
- Do not read unused HPO stream encoders in hw state log
- Add is_odm_enabled callback to skip init_odm on active ODM pipes
- Pause memory latency counters in cstate
- Block CAB notifications per ASIC
- Fix arithmetic and range checks: keep freesync vtotal difference
  signed, take bandwidth as u32 in kbps_to_peak_pbn, divide by the
  full divisor in add_fs_modes, bound the clock before HDMI colour
  depth search, clamp out-of-order timings, compute centring offset
  signed, keep HDMI VRR max refresh within u16, compute refresh rate,
  plane scale and max refresh (uHz) in 64 bits and saturate the fixed
  refresh rate to u32
- Reject 10-bit and out-of-range i2c addresses
- Add KUnit tests for the connector range checks
- Update cable ID precedence to match spec
- Make the Adaptive-Sync SDP line ASIC specific
- Add set_low_power_state for DCN315 clk_mgr
- Promote DMUB firmware to 0.1.88.0

Cc: Dan Wheeler <daniel.wheeler@amd.com>

Alvin Lee (1):
  drm/amd/display: Add Alternate + DRR p-state strategies for DCN6

Ashwin Santhosh (1):
  drm/amd/display: Make the Adaptive-Sync SDP line ASIC specific

Charlene Liu (1):
  drm/amd/display: Correct pg_status check

ChunTao (Chun-Tao) Tso (1):
  drm/amd/display: Set Replay frame skip enable DPCD per support

Deshui Guo (1):
  drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Dillon Varone (1):
  drm/amd/display: Block CAB notifications per ASIC

Eric Bernstein (1):
  drm/amd/display: Do not read unused HPO stream encoders in hw state
    log

Fangzhi Zuo (2):
  drm/amd/display: Manage Apple secondary DP links
  drm/amd/display: Disable FEC for 6K tiled displays

Ivan Lipski (1):
  drm/amd/display: Force disable DCN6 DPP cursor on plane reset

Michael Strauss (1):
  drm/amd/display: Update cable ID precedence to match spec

Rafal Ostrowski (2):
  drm/amd/display: Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE
  drm/amd/display: Remove PREPARE_BANDWIDTH block sequence opcode

Taimur Hassan (2):
  drm/amd/display: [FW Promotion] Release 0.1.88.0
  drm/amd/display: Promote DC to 3.2.411

Tom Chung (30):
  drm/amd/display: Validate link rate set index in edp_ilr_write
  drm/amd/display: Use scnprintf() in dcc_en_bits_read()
  drm/amd/display: skip writeback connectors in trigger_hpd_mst_set()
  drm/amd/display: Test the bound before dereferencing in debugfs parser
  drm/amd/display: Terminate the debugfs write buffer
  drm/amd/display: End the connector list iteration in
    trigger_hpd_mst_set()
  drm/amd/display: Count free MST time slots like DRM in
    increase_dsc_bpp()
  drm/amd/display: Test DSC fair share on 128b/132b MST links
  drm/amd/display: Offset the DSC fairness vars by link in the MST loops
  drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
  drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
  drm/amd/display: Give an unallocated MST payload no old time slots
  drm/amd/display: Do not report a failed DSC enable DPCD write as
    success
  drm/amd/display: Skip the EDID test response when no EDID was read
  drm/amd/display: Skip writeback connectors in update_phy_id_mapping()
  drm/amd/display: Clamp brightness to max in
    convert_brightness_to_user()
  drm/amd/display: Keep the freesync mode vtotal difference signed
  drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn
  drm/amd/display: Divide by the full divisor in add_fs_modes
  drm/amd/display: Bound the clock before the HDMI colour depth search
  drm/amd/display: Clamp out-of-order timings when filling the stream
  drm/amd/display: Compute the centring offset in signed arithmetic
  drm/amd/display: Keep the HDMI VRR max refresh within the u16 range
  drm/amd/display: Reject 10-bit and out-of-range i2c addresses
  drm/amd/display: Compute the refresh rate in 64 bits in
    set_master_stream
  drm/amd/display: Compute the plane scale in 64 bits
  drm/amd/display: Use simple_read_from_buffer() in debugfs read
    handlers
  drm/amd/display: Saturate the fixed refresh rate to u32
  drm/amd/display: Compute the max refresh in uHz in 64 bits
  drm/amd/display: Add KUnit tests for the connector range checks

Tony Cheng (2):
  drm/amd/display: Program ODM 4:1 in DC2
  drm/amd/display: Program ODM 2:1 with MPO in DC2

Wenjing Liu (4):
  drm/amd/display: Support windowed average bandwidth probes
  drm/amd/display: Pause memory latency counters in cstate
  drm/amd/display: Disallow P-state during probe measurement
  drm/amd/display: Require a stream scope for one-shot probes

Yi-Ling Chen (1):
  drm/amd/display: Add is _odm_enabled callback to skip init_odm on
    active ODM pipes

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |  10 +-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |   1 +
 .../display/amdgpu_dm/amdgpu_dm_backlight.c   |   2 +
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 129 ++++--
 .../display/amdgpu_dm/amdgpu_dm_connector.h   |   1 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c |   3 +
 .../amd/display/amdgpu_dm/amdgpu_dm_cursor.c  |   7 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 314 ++++-----------
 .../display/amdgpu_dm/amdgpu_dm_freesync.c    |   7 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  35 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.h |   6 +-
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |  64 +--
 .../tests/amdgpu_dm_backlight_test.c          |  24 +-
 .../tests/amdgpu_dm_connector_test.c          | 380 ++++++++++++++++++
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  32 ++
 .../tests/amdgpu_dm_mst_types_test.c          |  60 +++
 .../amd/display/dc/bls_builder/bls_builder.h  |   2 +-
 .../dc/bls_builder/dcn401_builder_internal.c  |  36 +-
 .../dc/bls_builder/dcn401_builder_internal.h  |   6 +-
 .../bls_builder/dcn401_non_seamless_builder.c |   4 +-
 .../dc/clk_mgr/dcn315/dcn315_clk_mgr.c        |  26 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c      |   2 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c |  57 +--  .../gpu/drm/amd/d=
isplay/dc/core/dc_resource.c |  80 ++--
 drivers/gpu/drm/amd/display/dc/dc.h           |   2 +-
 drivers/gpu/drm/amd/display/dc/dc_dp_types.h  |   8 +
 drivers/gpu/drm/amd/display/dc/dc_probe.h     |  15 +-
 .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |  17 +-
 .../dml2_core_dcn6_funcs_mode_programming.c   |  22 +-
 .../dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c |  50 ++-  .../dml2_pmo/dml2=
_pmo_dcn6_stage_optimizers.c | 107 +++--
 .../src/inc/dml2_internal_shared_types.h      |  13 +-
 .../drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c  |   3 +
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |  36 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |   7 +
 .../amd/display/dc/hwss/dcn35/dcn35_hwseq.c   |   4 +-
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   | 187 +++++++++
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.h   |   5 +
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   6 +-
 .../amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c |   4 +-
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |  62 ++-
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  27 +-
 .../gpu/drm/amd/display/dc/inc/core_types.h   |   3 +
 .../dc/link/protocols/link_dp_capability.c    |  36 +-
 .../link/protocols/link_edp_panel_control.c   |   3 +-
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.c   | 218 ++++++----
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.h   |   8 +
 .../dc/resource/dcn10/dcn10_resource.c        |  27 ++
 .../dc/resource/dcn10/dcn10_resource.h        |   4 +
 .../dc/resource/dcn20/dcn20_resource.c        |   1 +
 .../dc/resource/dcn201/dcn201_resource.c      |   1 +
 .../dc/resource/dcn21/dcn21_resource.c        |   1 +
 .../dc/resource/dcn30/dcn30_resource.c        |   1 +
 .../dc/resource/dcn301/dcn301_resource.c      |   1 +
 .../dc/resource/dcn302/dcn302_resource.c      |   1 +
 .../dc/resource/dcn303/dcn303_resource.c      |   1 +
 .../dc/resource/dcn31/dcn31_resource.c        |   1 +
 .../dc/resource/dcn314/dcn314_resource.c      |   1 +
 .../dc/resource/dcn315/dcn315_resource.c      |   1 +
 .../dc/resource/dcn316/dcn316_resource.c      |   1 +
 .../dc/resource/dcn32/dcn32_resource.c        |   1 +
 .../dc/resource/dcn321/dcn321_resource.c      |   1 +
 .../dc/resource/dcn35/dcn35_resource.c        |   1 +
 .../dc/resource/dcn351/dcn351_resource.c      |   1 +
 .../dc/resource/dcn36/dcn36_resource.c        |   1 +
 .../dc/resource/dcn401/dcn401_resource.c      |   1 +
 .../dc/resource/dcn42/dcn42_resource.c        |   1 +
 .../dc/resource/dcn42b/dcn42b_resource.c      |   1 +
 .../dc/resource/dcn60/dcn60_resource.c        |  15 +-
 .../dc/resource/dcn60/dcn60_resource.h        |   4 +
 .../gpu/drm/amd/display/dmub/inc/dmub_cmd.h   |  25 ++
 71 files changed, 1627 insertions(+), 598 deletions(-)

--
2.43.0

