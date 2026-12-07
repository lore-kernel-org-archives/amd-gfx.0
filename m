Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66219606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 14:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=odsUoqYH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 036BF10EAB6;
	Mon,  7 Dec 2026 14:39:32 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011002.outbound.protection.outlook.com
 [40.93.194.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E29F10EAB6
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 14:39:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BzPC0GEnNspYkm921/ddbe8I5GadxwLtYIYL49PGc8ltF7MMAZvrKCgxmyyK/lJTSIab0XYAgkU7z2CyAC+HzHWBGjm0fnHAspSMagGF6lcq+aw+RA8xJMLksifAVqYQslM9tW0Uk1U0hxoF72N9Z0CfvYVhbs2lzNUt4KMgP7sqbmtYL+F/uO8u9Nh18zSsTkTp+lsmY1EMqWmM7JvLOelypYff/2FZzuj6NDnb7Gnk4izUbvzPXZN5dzXx+eJAN+c9cP/K89kr7dkZ0iLEQTSjGA5V1irF5CD8NnPKGws3dq4HV4gUP4bAHNAzoOITPtdYwydER9UNzbZBw1LSKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ik8J/cdVRj4xrO5vzpRDW4ZubwIAya/PziRwShvGVis=;
 b=CXXlY/HWvSZOrzeewLh9NbPdfpNF6a7TyTAi+rO+cmwsT1nF3K56jjpsQbhiACbr9gdUizzVZoZFz0bSQDyZRcR0QPoBxevHcTsW4X1ml4hc8khlviuNVwiS7N0zpbeDzYGBQzdkx9KcLfqEkNJDI8axJ8HTzoiFbx0FUUpk6+kXvZCTpDjzGt969NObiX1/tndtHQWnx2pDVd0sNG+/zAZ5K/aCxCQuNrYJslB8l0rauwWaf/LJRzcIwfkNn9wsq8KD7p3EPeXwcwGYnqVoa3jzLvL5kmD60Lv/7i3IaR2/UNF4LbNeMG5oUWw2djjgFQBjg0C/o/fT5LBHfut0Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ik8J/cdVRj4xrO5vzpRDW4ZubwIAya/PziRwShvGVis=;
 b=odsUoqYHspjXVachDKLks32Y8uv7s8EHQWZQB6gi/bkwmgXmcECKXXmH7IcwjGMwRfipq8is0VmGcsW4C0BtKPXWldPEumixStFvAhgf+syWczVDaraDLkVnIKOdBACJbpaDOn97YhG4RgJJjWoaF4YuKVa9IMr0OAOcuM/KG7I=
Received: from DS0PR12MB6534.namprd12.prod.outlook.com (2603:10b6:8:c1::19) by
 SJ2PR12MB7866.namprd12.prod.outlook.com (2603:10b6:a03:4cc::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 14:39:21 +0000
Received: from DS0PR12MB6534.namprd12.prod.outlook.com
 ([fe80::b2e1:64e5:3b9e:738a]) by DS0PR12MB6534.namprd12.prod.outlook.com
 ([fe80::b2e1:64e5:3b9e:738a%4]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 14:39:19 +0000
From: "Wheeler, Daniel" <Daniel.Wheeler@amd.com>
To: "Zhang, George" <George.Zhang@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Wentland, Harry" <Harry.Wentland@amd.com>, "Li, Sun peng (Leo)"
 <Sunpeng.Li@amd.com>, "Pillai, Aurabindo" <Aurabindo.Pillai@amd.com>, "Li,
 Roman" <Roman.Li@amd.com>, "Lin, Wayne" <Wayne.Lin@amd.com>, "Chung,
 ChiaHsuan (Tom)" <ChiaHsuan.Chung@amd.com>, "Zuo, Jerry" <Jerry.Zuo@amd.com>, 
 "Wu, Ray" <Ray.Wu@amd.com>, "LIPSKI, IVAN" <IVAN.LIPSKI@amd.com>, "Hung,
 Alex" <Alex.Hung@amd.com>, "Lin, Ping Lei" <PingLei.Lin@amd.com>, "Chen,
 Chen-Yu" <Chen-Yu.Chen@amd.com>
Subject: RE: [PATCH v2 00/30] DC Patches for Nov 30 2026
Thread-Topic: [PATCH v2 00/30] DC Patches for Nov 30 2026
Thread-Index: AQHdgdIxrtpO5z72/0KS4W76b5wMXLdRpeCw
Date: Mon, 7 Dec 2026 14:39:18 +0000
Message-ID: <DS0PR12MB65341421DC17509E5E63F3F39C572@DS0PR12MB6534.namprd12.prod.outlook.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
Accept-Language: en-CA, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-07T14:39:15.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR12MB6534:EE_|SJ2PR12MB7866:EE_
x-ms-office365-filtering-correlation-id: 6ca5421c-5c86-41df-453f-08df546fe048
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261026121527099003|261022105027099003|10067099003|261021135927099003|261028144727099003|261022113327099003|261102123227099003|6133799003|11063799006|38070700021|261009223027099003|3023799007;
x-microsoft-antispam-message-info: c2cawlCmBO+kkaNBzgrRmnO8Gbvc0NY15BWhypHc9GFNdfKbkiRGMAfdW4SmYTsXvZUttkCNPvqu9BtZOG1moOLUIIKR/xu9yLKAG08zW4y+V7IqOXTja3rVQBEndS1FEw5eHP++jFiRr6xeZBp8aVR7OtxiNFkK7oRyO5ZfCOAfMv8z0TF8FjPxO4DjkuJGSn2K3JHnwens8IbhcPLPGYWeXWS8gMR6K+Cbmzk3lgPM8rPE7bjHAHBSROyk4RKmADBvlYmV9Oncp50iUuK7Rhp2YNbVlT2jieozuZAwOu5Dp5g2S/z4EgAaGjVP55Ldar3e18MdD2nOGX3NDp+PEqQNAsaujSHTOBR+dIJzgDT0WgFckmCjj+STB+zFODbaOjhqWdEFTdZaqKAl1B/Pcznl+RjMOGwHD7slyfx/JCuOYnK9qi6aHqVwvUMgkjw8jJZCvt1ymch0ZRlroD4FVhGe3OSDOO0PkbOksz24kN4oE9ncGweojTg+BEjdXsbWEvwbgKF8Vdsf97b+aOphIF8yTfboalOX0E9yvJuwxsaOMXP90Dg79QTbvTMWH7di7H5VJX/skCcFJlvBwQhVJlNjmuQLFG/sPLOwPAhBmbKh/pySjPD+RsARHEYxVebbYHuYWQxRuOR7XKSYCSMyd/MF2ObKi7uqPeTkOTCUjWl63SBFXI2ufrGJ71IstiajgtW3RsI3a0Uvk+RR/mAKm9Fcch+Czu/1cL5Y95W/yYA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6534.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026121527099003)(261022105027099003)(10067099003)(261021135927099003)(261028144727099003)(261022113327099003)(261102123227099003)(6133799003)(11063799006)(38070700021)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?3gKU7A4Xh6cv8l+L1UMdVCXCEAxuUv7LmGNOsmoXE4oezrjVveFG5UzTvh?=
 =?iso-8859-1?Q?rhiuirBJwruKnXFat+72z9pb4mSly8LeN/OplZB+MkBCiaSCDjPpqHcB9v?=
 =?iso-8859-1?Q?E/pWtA0S5pzvWj15b9N36wBX/OjJSg+0MHSe7NhbNKXrhSdICOAvPzuh3h?=
 =?iso-8859-1?Q?e9CQQ0M+RcRgZ7zr1KZ4ay1Er8CTXLwtUGhtoQmEMGj/4OOMzMVrSPo8mV?=
 =?iso-8859-1?Q?ZxPbHRl58BEXEdtJXK/QG2VcBZfZAkl0oQtmbn9O4XE/cOQ78MG3X2Pbfp?=
 =?iso-8859-1?Q?1POjMC7FrMgs68JPbO17X6XqP7bEBqplxcnJIVv4T5gUB6vTYXkdudgeRx?=
 =?iso-8859-1?Q?zCqxMzL6vrtpnY+qQaUwxtj4waiJDx+yLJ6zH3RjeMdYkjdhJnKjG92HP3?=
 =?iso-8859-1?Q?JF28dabnM0tf+oLxBQQGZK9VYcqQp2BCMvZZjyn5+JKYu0xVhw3Qi+j0yP?=
 =?iso-8859-1?Q?SLONaIlHyNu930fZ7yqy9hwba9jFTx5eih5G3oZh5t4IqEGslhX+8rsWYv?=
 =?iso-8859-1?Q?04/frkCGQSygSD3Jz3xYbtqqZlo8yg+fKzomY30vVzIIVbHx09rGW3V2No?=
 =?iso-8859-1?Q?3BbHwIU1bL2AYmhC8CYkpl51+zi1jxphYNl11gBc3TaAMYUt6P6mPaos3M?=
 =?iso-8859-1?Q?20SUqp0SiwjK8VTec7bqbvAktQIw213vxWngqN/pjSyh0zC8SxRrm+VMOJ?=
 =?iso-8859-1?Q?0gb0heAlPpRSA1/g4UDOgnrZLr9iajaq52NNKhcmnG3OXwjmIIeG9ekKq8?=
 =?iso-8859-1?Q?/2Ql8zdrp1+Bi7nyuOJMpZeRshbYGrDJQ6g9CgOlxq0wNg6Bey9YBUixXb?=
 =?iso-8859-1?Q?1KZYfKrLYE372IZN2ORUyBeK6LrCyeRXvQhP6JOlYwzBB2lU/jmMQtJrhp?=
 =?iso-8859-1?Q?gGWJySG+mQ0iLqU26sbdfGMM7YyplyWwRGIHORJ6xxaCxvhoVeJrVNdHdq?=
 =?iso-8859-1?Q?l0zST5TgncJ91b5MhxKnZLVGvwEX7tTYJdB5v3Pn+qMOgMLGuyrE2PZL3h?=
 =?iso-8859-1?Q?AyBOpnWpf+JOjLcKjTmyaA3VC8bB1j6kF2oo2RNWoQRg/8hknUPU4rQ+6O?=
 =?iso-8859-1?Q?eoiYXskDaxcKYyEjjh4aArGlH46FOTsINt3bqrZsBfnyijCLaILRhk20tZ?=
 =?iso-8859-1?Q?BzGi+1cvPiBjM314PyLjEbO6rqf6YjIoTJL3agUw/wWZcPQdGyc/QUsZoZ?=
 =?iso-8859-1?Q?t8A6uMLNNosaVtG7TLVSPEy/ESpEkvUM4hxn1C0NRX8Os4BGkhVqM5KocB?=
 =?iso-8859-1?Q?v2y/+MKbeao38h4jef3vvlrRVZQhaadknQx2gX5dlZvkXhUqvcDWu9q6GW?=
 =?iso-8859-1?Q?aKErlKGMjZYBaHPq+507b13iJtim2bnye7jiK5e5rDfFBhqpCrg8nrgk9A?=
 =?iso-8859-1?Q?oCWKRyUyF/9sXS9BbIzqlioZjkV8c+f3YCfc8RP3QfYTPHOCjNEZBKoy6R?=
 =?iso-8859-1?Q?dkri+K4sQ9Cj6t+qCyYylDSAWc5OUkT9d/5LlGJfHMdzqBJHQLM7XdPb0J?=
 =?iso-8859-1?Q?8OcP/jqn84bjrSPGR2caFNTgmEKQ0cJXxAprGWjqdHB0PanQ4c7ZDNuWmn?=
 =?iso-8859-1?Q?Bu2zIt6B+nVT6u8VUEqtdOImUzePJwsZ65bHwiPJPxBJLlHKcm/lpVmthX?=
 =?iso-8859-1?Q?xlxBswlvbXIwKqt9zMJkM3558Muam3aiwNxIK+1Jkgi3vtAx9deYMhearJ?=
 =?iso-8859-1?Q?c3S4LL2lPBocodK/EL9yg26cnr0XBOPJl072zgqJOgttsZp6Rk5uH1ty48?=
 =?iso-8859-1?Q?uiOn0Lnt1CtVjsDvaDf3LoErGqJn9OjOZobKRrKBbvLbvX?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6534.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ca5421c-5c86-41df-453f-08df546fe048
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 14:39:19.0403 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TJmSO8C6njCTGtD1qfynBv0C4xzT2WGp7dET9qPhndhLKXWADRKUuNnhC/AbwyyxmEzk3d4HYrJDc2xbRGXC7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7866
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


The patchset consists of the amd-staging-drm-next branch (Head commit -> 55=
6428918ef450c264a0ab0a9c1f234bc98babe0 -> drm/amdgpu: fix function paramete=
r documentation warnings) with new patches added on top of it.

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
From: Zhang, George <George.Zhang@amd.com>
Sent: Tuesday, December 1, 2026 3:23 PM
To: amd-gfx@lists.freedesktop.org
Cc: Wentland, Harry <Harry.Wentland@amd.com>; Li, Sun peng (Leo) <Sunpeng.L=
i@amd.com>; Pillai, Aurabindo <Aurabindo.Pillai@amd.com>; Li, Roman <Roman.=
Li@amd.com>; Lin, Wayne <Wayne.Lin@amd.com>; Chung, ChiaHsuan (Tom) <ChiaHs=
uan.Chung@amd.com>; Zuo, Jerry <Jerry.Zuo@amd.com>; Wheeler, Daniel <Daniel=
.Wheeler@amd.com>; Wu, Ray <Ray.Wu@amd.com>; LIPSKI, IVAN <IVAN.LIPSKI@amd.=
com>; Hung, Alex <Alex.Hung@amd.com>; Lin, Ping Lei <PingLei.Lin@amd.com>; =
Chen, Chen-Yu <Chen-Yu.Chen@amd.com>; Zhang, George <George.Zhang@amd.com>
Subject: [PATCH v2 00/30] DC Patches for Nov 30 2026

This version brings along the following updates:
- Harden AUX handling: clamp the AUX reply length as unsigned, keep the
  DPCD read result signed in the MST ISR, and copy only the status byte
  on a DMUB AUX write status retry, with a test for the reply copy
- Cast the clamped rate conversion
- Make BLS sequences compliant: split HWSS_CURSOR_LOCK into flat BLS
  operations and make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant
- Account for downspread and DFS in clock validation and read the max
  LSDMA bandwidth from DMU
- Precompute EASF lookup thresholds
- Add pipe init to core2
- Fix HDMI FRL no_timeout behavior
- Re-enable driver-controlled HUBP/DPP power gating on DCN42 and DCN42b
- DC2: program DSC on one stream, program YCbCr output, flip every DPP
  pipe of the stream, skip streams with no OTG master, and sync OTG
  timing in the non-seamless commit
- DC2: add a per-ASIC default for DC2 selection and report BLS step
  overflow behind a debug option
- Disable Replay and PSR across GPU reset and correctly block Panel
  Replay on MST
- Cover gamma 2.4 and 2.6 on the wide curve
- Improve P-state admissibility logic and revoke alternate channel
  P-State before pipe teardown
- Refactor Max VStartup calculations for DCN6
- Add VRR support on direct MST sinks
- Move shared dcn401 builder code to its own file

v2: Fixed the incorrect cover letter and added missing patches from v1

Charlene Liu (1):
  drm/amd/display: enable dcn42b hubp/dpp pg control from driver side

Dillon Varone (2):
  drm/amd/display: Refactor Max VStartup calculations for DCN6
  drm/amd/display: Improve P-state admissability logic

Fangzhi Zuo (1):
  drm/amd/display: VRR Support on Direct MST Sinks

Harry Wentland (1):
  drm/amd/display: cover gamma 2.4 and 2.6 on the wide curve

Ilya Bakoulin (2):
  drm/amd/display: Account for downspread and DFS in clock validation
  drm/amd/display: Fix HDMI FRL no_timeout behavior

Ivan Lipski (2):
  drm/amd/display: Read max LSDMA BW from DMU
  drm/amd/display: Revoke alternate channel P-State before pipe teardown

James Lin (2):
  drm/amd/display: cast clamped rate conversion
  drm/amd/display: Allow disabling CRC capture when the stream is gone

Leo Chen (1):
  drm/amd/display: Re-enable HUBP/DPP Driver PG on DCN42

Peichen Huang (1):
  drm/amd/display: block pr in mst right

Piotr Maziarz (1):
  drm/amd/display: Split HWSS_CURSOR_LOCK into flat BLS operations

Rafal Ostrowski (1):
  drm/amd/display: Make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant

Taimur Hassan (1):
  drm/amd/display: Promote DC to 3.2.410

Tom Chung (4):
  drm/amd/display: clamp AUX reply length as unsigned
  drm/amd/display: keep the DPCD read result signed in the MST ISR
  drm/amd/display: copy only the status byte on a DMUB AUX write status
    retry
  drm/amd/display: test the DMUB AUX write status reply copy

Tomasz Siemek (2):
  drm/amd/display: Add pipe init to core2
  drm/amd/display: Add a per-ASIC default for the DC2 selection

Tony Cheng (7):
  drm/amd/display: Program DSC on one stream in DC2
  drm/amd/display: Flip every DPP pipe of the stream in DC2
  drm/amd/display: Report a DC2 BLS step overflow behind a debug option
  drm/amd/display: Program YCbCr output in DC2
  drm/amd/display: Skip a stream with no OTG master in DC2
  drm/amd/display: Sync OTG timing in the DC2 non-seamless commit
  drm/amd/display: Move shared dcn401 builder code to its own file

deguo (1):
  drm/amd/display: Precompute EASF lookup thresholds

 .../display/amdgpu_dm/amdgpu_dm_connector.c   |   44 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c |   12 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    |    8 +-
 .../display/amdgpu_dm/amdgpu_dm_mst_types.c   |    5 +-
 .../tests/amdgpu_dm_connector_test.c          |  130 ++
 .../amdgpu_dm/tests/amdgpu_dm_crc_test.c      |    4 +-
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     |   81 +
 .../tests/amdgpu_dm_mst_types_test.c          |    2 +
 drivers/gpu/drm/amd/display/dc/Makefile       |    1 +
 .../amd/display/dc/bls_builder/bls_builder.c  |    2 +-
 .../amd/display/dc/bls_builder/bls_builder.h  |    5 +
 .../dc/bls_builder/bls_builder_internal.h     |    3 +-
 .../bls_builder/bls_builder_private_types.h   |    9 +-
 .../dc/bls_builder/dcn401_builder_internal.c  | 1817 +++++++++++++++++
 .../dc/bls_builder/dcn401_builder_internal.h  |    8 +
 .../dc/bls_builder/dcn401_init_builder.c      |   16 +-
 .../bls_builder/dcn401_init_builder_legacy.c  |    2 +-
 .../bls_builder/dcn401_non_seamless_builder.c |  125 +-  .../dc/bls_builde=
r/dcn401_seamless_builder.c  | 1755 +---------------
 .../display/dc/bls_executor/bls_executor.c    |  175 +-
 .../display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c  |   35 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c |  305 ++-
 .../gpu/drm/amd/display/dc/core2/dc_core2.c   |   45 +-
 .../gpu/drm/amd/display/dc/core2/dc_core2.h   |    8 +
 .../drm/amd/display/dc/core2/dc_core2_init.c  |   71 +-
 drivers/gpu/drm/amd/display/dc/dc.h           |    4 +-
 .../amd/display/dc/dc_api_dispatch/api_shim.c |   30 +-
 .../amd/display/dc/dc_api_dispatch/api_shim.h |    1 +
 .../amd/display/dc/dcn10/dcn10_cm_common.c    |    4 +-
 .../amd/display/dc/dcn30/dcn30_cm_common.c    |    2 +
 .../dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c |   43 +-
 .../dml2_core_dcn5_funcs_mode_support.c       |   11 +-
 .../src/dml2_core/dml2_core_dcn6_calcs.h      |    6 +-
 .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |   19 +-
 .../dml2_core/dml2_core_dcn6_calcs_dchub.h    |    6 +-
 .../dml2_core_dcn6_funcs_initialize.c         |    3 +
 .../dml2_core_dcn6_funcs_mode_support.c       |   18 +-
 .../src/dml2_core/dml2_core_shared_types.h    |    1 +
 .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c |   20 +-
 .../src/inc/dml2_internal_shared_types.h      |    2 +
 .../display/dc/hubbub/dcn10/dcn10_hubbub.c    |    1 +
 .../display/dc/hubbub/dcn20/dcn20_hubbub.c    |    1 +
 .../display/dc/hubbub/dcn201/dcn201_hubbub.c  |    1 +
 .../display/dc/hubbub/dcn21/dcn21_hubbub.c    |    1 +
 .../display/dc/hubbub/dcn30/dcn30_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn301/dcn301_hubbub.c  |    1 +
 .../display/dc/hubbub/dcn31/dcn31_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn32/dcn32_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn35/dcn35_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn401/dcn401_hubbub.c  |    3 +-
 .../display/dc/hubbub/dcn42/dcn42_hubbub.c    |    3 +-
 .../display/dc/hubbub/dcn60/dcn60_hubbub.c    |    1 +
 .../amd/display/dc/hwss/dce110/dce110_hwseq.c |   19 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |  133 +-
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |    2 +
 .../amd/display/dc/hwss/dcn10/dcn10_init.c    |    1 +
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   |   45 +-
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.h   |    5 +-
 .../amd/display/dc/hwss/dcn20/dcn20_init.c    |    1 +
 .../amd/display/dc/hwss/dcn201/dcn201_init.c  |    1 +
 .../amd/display/dc/hwss/dcn21/dcn21_init.c    |    1 +
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |   32 +-
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.h   |    2 +-
 .../amd/display/dc/hwss/dcn30/dcn30_init.c    |    1 +
 .../amd/display/dc/hwss/dcn301/dcn301_init.c  |    1 +
 .../amd/display/dc/hwss/dcn31/dcn31_init.c    |    1 +
 .../amd/display/dc/hwss/dcn314/dcn314_init.c  |    1 +
 .../amd/display/dc/hwss/dcn32/dcn32_hwseq.c   |  102 +-
 .../amd/display/dc/hwss/dcn32/dcn32_hwseq.h   |    5 +-
 .../amd/display/dc/hwss/dcn32/dcn32_init.c    |    1 +
 .../amd/display/dc/hwss/dcn35/dcn35_hwseq.c   |    3 +-
 .../amd/display/dc/hwss/dcn35/dcn35_init.c    |    1 +
 .../amd/display/dc/hwss/dcn351/dcn351_init.c  |    1 +
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |   74 +-
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.h |    5 +-
 .../amd/display/dc/hwss/dcn401/dcn401_init.c  |    3 +-
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   |   56 +-
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.h   |   13 +-
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |    1 +
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |   33 +-
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.h   |    2 +-
 .../amd/display/dc/hwss/dcn60/dcn60_init.c    |    1 +
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  172 +-
 .../display/dc/hwss/hw_sequencer_private.h    |   22 +-
 .../gpu/drm/amd/display/dc/inc/core_types.h   |    2 -
 .../amd/display/dc/inc/dc_core_interface.h    |   14 +-
 .../gpu/drm/amd/display/dc/inc/hw/dchubbub.h  |    1 +
 .../gpu/drm/amd/display/dc/inc/hw/hw_shared.h |    2 +
 .../drm/amd/display/dc/link/link_dpms_v1.c    |    1 +
 .../dc/link/protocols/link_dp_panel_replay.c  |   20 +-
 .../display/dc/link/protocols/link_hdmi_frl.c |   25 +-
 .../display/dc/link/protocols/link_hdmi_frl.h |    1 +
 .../dc/resource/dcn42/dcn42_resource.c        |    4 +-
 .../dc/resource/dcn42b/dcn42b_resource.c      |    4 +-
 .../dcn60/dcn60_soc_and_ip_translator.c       |    2 +
 .../display/dc/sspl/dc_spl_scl_easf_filters.c |  478 ++---
 .../display/dc/sspl/dc_spl_scl_easf_filters.h |    3 +-
 .../workaround_manager/workaround_manager.c   |  122 +-
 .../amd/display/modules/freesync/freesync.c   |    2 +-
 99 files changed, 3748 insertions(+), 2536 deletions(-)  create mode 10064=
4 drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c

--
2.56.1

