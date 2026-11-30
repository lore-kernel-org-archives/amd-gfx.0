Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CFC606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 14:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bE0RZIxg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75DEC10E8B4;
	Mon, 30 Nov 2026 14:11:09 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010029.outbound.protection.outlook.com
 [52.101.193.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDF5110E8B4
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 14:11:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LeKrlRFWuToq8npHP/o0PDe9DJBo/+18mArMv1HubFplqs3lCvUTrQrO8j8c6al3I/QY6Fre3WfeOirXoUuHuzvkdb1uwoU/EZ3n9vzk56IKVVYZIJLp9tVGbnQeF7ejXHI0bOXye9EDwMbiQSE5nTRXCaSG/b9uru0QgP10VLNpPCU1R0MhVu2QEz6V09r7CND65r16HKf48n/0xIPGXXDbJMMWMj5xt0bnjnDrwkdwdY52p/GgkUJbRttzpQp/R2bP7DauSMkGGUbF5f/h2RagU2ZmqdOM/riqS3LZEvc8AJK4wkn3mUsxTXO2FcFiq9A5iTHVN+2kCwXfiVxt6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P3FcsW89G8A+tdXYPeokaeritCeCWcZwyoTGLmMw8Wc=;
 b=j6ipOzZCqcoicMC3LV3brwStz+e40dwrAPljJROc2xHBbhfjpmgACFai9pCb5FswLkNv/dZBPfNgdu7oHl1ykxVBtz0ycJJu77OVKIW6Y/20tRweeKfBxsotJDrPMSAYl0J0QHKfmLx7GjgbT9E1UO4fIab02lWjiXbSODbrQ9YhJk4dg7xrVn+zSdcjSz6fuU60QYfZIwirV4Uv0mv+VQ5nwPXAEgZxTTGQLnQx7hmuUq0c35ipcpmt89RNnxBDpMLJuU27G+VqimO82CFy9lQiOtmTwilNhQnMPfHQpAHweZ0CcBPgbyt15zL7l6eXCTeQjaKFq+NcuRi+cBdyXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P3FcsW89G8A+tdXYPeokaeritCeCWcZwyoTGLmMw8Wc=;
 b=bE0RZIxg8la2Eb3j2IeIhHUczT1aWOwlhVlfXf7dIaA8B8Z42QgVtPLIkmHwA6PL81IOryg+LVXFneAArBE6jk+Dao45AuEo8RYXmx/HLqjAo9wUWBLksWMoAJccSWH+SrQ/KB/s3hW/H7itXsUDPkwnEjmM3jnnz0ejXX6YO+g=
Received: from DS0PR12MB6534.namprd12.prod.outlook.com (2603:10b6:8:c1::19) by
 PH0PR12MB5680.namprd12.prod.outlook.com (2603:10b6:510:146::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 14:10:59 +0000
Received: from DS0PR12MB6534.namprd12.prod.outlook.com
 ([fe80::b2e1:64e5:3b9e:738a]) by DS0PR12MB6534.namprd12.prod.outlook.com
 ([fe80::b2e1:64e5:3b9e:738a%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:10:57 +0000
From: "Wheeler, Daniel" <Daniel.Wheeler@amd.com>
To: "Chen, Chen-Yu" <Chen-Yu.Chen@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Wentland, Harry" <Harry.Wentland@amd.com>, "Li, Sun peng (Leo)"
 <Sunpeng.Li@amd.com>, "Pillai, Aurabindo" <Aurabindo.Pillai@amd.com>, "Li,
 Roman" <Roman.Li@amd.com>, "Lin, Wayne" <Wayne.Lin@amd.com>, "Chung,
 ChiaHsuan (Tom)" <ChiaHsuan.Chung@amd.com>, "Zuo, Jerry" <Jerry.Zuo@amd.com>, 
 "Wu, Ray" <Ray.Wu@amd.com>, "LIPSKI, IVAN" <IVAN.LIPSKI@amd.com>, "Hung,
 Alex" <Alex.Hung@amd.com>, "Lin, Ping Lei" <PingLei.Lin@amd.com>, "Chen,
 Chen-Yu" <Chen-Yu.Chen@amd.com>, "Chen, Chen-Yu" <Chen-Yu.Chen@amd.com>
Subject: RE: [PATCH 00/27] DC Patches Nov 30 2026
Thread-Topic: [PATCH 00/27] DC Patches Nov 30 2026
Thread-Index: AQHdfKnuuoEcRyPmUE6mdcHt48u2TLdGr2Ow
Date: Mon, 30 Nov 2026 14:10:56 +0000
Message-ID: <DS0PR12MB6534B7128913052620C489869C4E2@DS0PR12MB6534.namprd12.prod.outlook.com>
References: <20261125065631.3889665-1-chen-yu.chen@amd.com>
In-Reply-To: <20261125065631.3889665-1-chen-yu.chen@amd.com>
Accept-Language: en-CA, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-11-30T14:10:58.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR12MB6534:EE_|PH0PR12MB5680:EE_
x-ms-office365-filtering-correlation-id: 3503e40e-3814-472a-f14b-08df4eebc0ea
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022113327099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: 77Ul9XIDqmXGSBRUsvS4Iav+fRoZT+bMolEjyvKdqH0gg/w5YSEs4Pat+z8cjmJYGQdR1tHj3jcjUcJHO37RMx0/g3yAj7iBjhdCLG6kIU5PtW5aLu/QU9cQZB6KEkTPgPwD2J7w2LIEh852gsb8F/ucB38KRCLstlEG5VZjAkqxbbz2gVykcZTJ6lU3R7jweL0+r4mCUq/frkFz0XkUDTBSWJuJn5ahumQKxlvZ1a4LL/i+bo3fDF8aaBNsstWMA9oivfViWHHxNR4gDoK8RelOIWt9y5Dc1JgPP1tyHyzb83MHOcaiw3yOJMaj4SWepww23NRnxK9dpqR2MLD40sc8aFntAWVUASz2gx6xRYD+Jej/DhsP4ok8JFyDoGMfmRZTTcSnVsSbinWVTTK94bkIaKdeOu3ksAUyDrROh/gmMSVDWoj+3XzMhsUQjA5B9znvX2Dul4FBdv559J9dpgowxInO8dD5YE3KD/y2NlCZVNzQaHS517pM7I9GXKQT065UMznu0uNC/7TwWUO6QUvFlH2W6lsSxRtJog6TgPX4mHUf15pQZ6KnzI95nRvkf+e99dRzt/btzp4FlCs7jYSW25CUuqMRD2OqWVs4jENNvtUCrYSBTveeKnMzqGk3V+SFCP1SzBWfoR7AtullfLng+6wmrFi5FUZKwiuyLpWjHxunBiXfcGepcuvtm0dA5t6c/4D0x06wuSks77UYFuGn5vwwdgOLclwwiM1JR3s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6534.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?WVdOyGUy4grxJ6ITdsb1PdPSbDjTZss9pDTj7VWkhgI4SEj4dDyprEToxq?=
 =?iso-8859-1?Q?7o2KeQEitOZjFs8+nGRsx3Wluad7b80CfDu3Jc31Jumo+XmAIa0Tm8BnXR?=
 =?iso-8859-1?Q?+jshCFkhtdEtyqDeTUh+pl2POfyUOMn6G0+nBZYj4xHRYsXXLu0V4vyEMV?=
 =?iso-8859-1?Q?JTf9ao6MQKDvvXpO1mxr7o446rm/2UgkIywCEoNBii2L6aDdO9ytYFXUMp?=
 =?iso-8859-1?Q?sl7Pcb22Wtjp+XaiLP1YB6MXcdXBvWwSekBKN4x/esOqgZtbWq+7qa/NJq?=
 =?iso-8859-1?Q?9Qs1NIkSFJiWKpylS90tk732XUMVvz9B/GM8sIFJEvoz2vZG4phhqy0qrj?=
 =?iso-8859-1?Q?GE6mT/yAjVBMoCusUlpdmsH+ANXeaKR8TnK0M8NLGGneHNcrXZyZAJBSbQ?=
 =?iso-8859-1?Q?gHxbu6W0Ahp0+9N3Rl0lialIn+vv9FO93HMy9gPOZBG8WT6/stPfFPp78U?=
 =?iso-8859-1?Q?tnNUNpNF6Vtly4uYgpMcCOMGp5MGbT6TCAfts41T9PcoYA3HYZfHEyjyIW?=
 =?iso-8859-1?Q?R8waH61llLHBVUfAp3s/gsxIWAi1T08PXW6n9FvXLBnBTfGz92XBd/3NQh?=
 =?iso-8859-1?Q?HvfTrHGDISrLbIVb5hTmKe5JAadagaZ3uijXoACbUkX4FpoD6ov9ZbiqEP?=
 =?iso-8859-1?Q?jTwRbN3dz/T72OGxJ3dCWwGs9N2cVyxC7AWgsZ854tlce7y0YEpKW8xsfl?=
 =?iso-8859-1?Q?gCCdtJswX/OW6SJQmvbaxLwgH4xvM3Cy/IZuIGz1jpu8vst4d6urT89B8t?=
 =?iso-8859-1?Q?8z8wBVfyywwRnFaJWsKRbt7ICNvH0g5Gk/3DZ4AxL5qJl6RxBZ4oYkCNp0?=
 =?iso-8859-1?Q?m3tvz3fHfb/uH88cRPWBMMnUowkp6hCCIXHYpsZGcZ4ZilUbOgpsLgi58R?=
 =?iso-8859-1?Q?SNOYdX+H6N6LxaH6MJGSsr2T0RYs+eivzctEFuEu+lEcmAh5GSiGrUiRh+?=
 =?iso-8859-1?Q?VWFQnEdpyZMFD7XTpGZ2/g9mhmmS8J8Qe2JZF9DikmUpZtJ2l5+EypFbm+?=
 =?iso-8859-1?Q?rRfiAGQTvRGBiShUKAzEKm/5Kgm8nGpAxTpfXqMOAMTEtmG7Ud+FyqG5Fx?=
 =?iso-8859-1?Q?vPcfEksap9DIJ6JgpzFjIolAJjzV+HIdAMXU2mIm6MOSU3k6M+k4AlGYTC?=
 =?iso-8859-1?Q?L6SIm8pFtar2LK8tqdMm+mT/XVY293NzhgYHsoLaJK+nEVVRBsg1Yz5LvQ?=
 =?iso-8859-1?Q?ZtAIah+M06mXUYg2ZdrRP5VyuC9eYCXj9wI+0+Jhr4+aKI64XV5hFsadsQ?=
 =?iso-8859-1?Q?SNu5TzUBb50uA+9axKvfRgSDPrdIVfnBa+smiIDijHQjlFgoN/nH8rzk17?=
 =?iso-8859-1?Q?7/iz/9bzeWeQ14HZ8vSOXZnZ5Eix1hY2aWk7FMqxQjcbk+bjo+6SI2UyFP?=
 =?iso-8859-1?Q?0eq9Kw/yv1cDSWNArmQZMk1wGgCfg71MrWdRlZdWDOZXy3s4UY3sGLvo5W?=
 =?iso-8859-1?Q?9Xb3xrtRSPH3EoN+/E0wUadpW9kxfmrsfFPEBlu7HSqjTRACd/Tx9IkZab?=
 =?iso-8859-1?Q?ge8X8KNLI+tb8ZmZMyBm7hVIYLmF/f0BKzu5jue3fNnKvBULt/w+DillJI?=
 =?iso-8859-1?Q?9F2OHgzsIv1MBMqCvNltLz7Wy1122ut7MsNB8x8BQ4xdKIyQLnfygX2ZVs?=
 =?iso-8859-1?Q?8JZmOH114soZigeou+qKp9OTdO3Epn0Hma4hJN4kDY3hXgK4JM6jIngQf5?=
 =?iso-8859-1?Q?XO5ktLzUBsXrJVJet4Wg35pulrx0Wrv2aZlu33gq7xLGbmaWzNZyNCLjfa?=
 =?iso-8859-1?Q?M9lKMNv+zs8l/zgscVRbYWdGzncAYv0OR5w5cFEkTbWTqp?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6534.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3503e40e-3814-472a-f14b-08df4eebc0ea
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 14:10:57.0596 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qjLxBuIbLipdLAugNjLcVAs9z5IZWqnbMTLZdM+PVACOQMddIdLkCpA9OC0oMq46SuDnRFl5n14szYB7IEbZJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5680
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


The patchset consists of the amd-staging-drm-next branch (Head commit -> 5e=
6d3a550bc82ddce90a29936267331e18a7d725 -> drm/amd/display: Fix aux timeout =
callback across engines) with new patches added on top of it.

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
From: Chenyu Chen <chen-yu.chen@amd.com>
Sent: Wednesday, November 25, 2026 1:55 AM
To: amd-gfx@lists.freedesktop.org
Cc: Wentland, Harry <Harry.Wentland@amd.com>; Li, Sun peng (Leo) <Sunpeng.L=
i@amd.com>; Pillai, Aurabindo <Aurabindo.Pillai@amd.com>; Li, Roman <Roman.=
Li@amd.com>; Lin, Wayne <Wayne.Lin@amd.com>; Chung, ChiaHsuan (Tom) <ChiaHs=
uan.Chung@amd.com>; Zuo, Jerry <Jerry.Zuo@amd.com>; Wheeler, Daniel <Daniel=
.Wheeler@amd.com>; Wu, Ray <Ray.Wu@amd.com>; LIPSKI, IVAN <IVAN.LIPSKI@amd.=
com>; Hung, Alex <Alex.Hung@amd.com>; Lin, Ping Lei <PingLei.Lin@amd.com>; =
Chen, Chen-Yu <Chen-Yu.Chen@amd.com>; Chen, Chen-Yu <Chen-Yu.Chen@amd.com>
Subject: [PATCH 00/27] DC Patches Nov 30 2026

This DC patchset brings improvements in multiple areas. In summary, we high=
light:

- Avoid per-entry long division in __drm_lut32_to_dc_gamma
- Add more diagnostic logging, a debug option to force the DP link rate
  and per-CRTC pstate method in connector debugfs
- Reject Replay activation on an inactive link
- Decouple PROGRAM_CURSOR_UPDATE_NOW from dc and pipe_ctx
- Add DPMS-v2 init and tx init, and implement link_set_dpms_off_v2
- Derive DCN6 DSCCLK range from DISPCLK
- Carry stream and plane update bits in update_flags and add vsync and
  immediate flips to the DC2 seamless update
- Preserve bandwidth floors in overrides
- Set HDMI bypass earlier
- Add DMUB timer reference clock to ref_clocks
- Guard connector I2C transfer without DDC pin
- Refactor ABM_SET_PIPE and ABM_SET_IMMEDIATE_DISABLE
- Add amdgpu_dm_dmub tests for alt-ch apertures, SET_CONFIG sync wait,
  AUX transfer timeout and fused IO replies
- Use Z8 enter plus exit for vblank reserve
- Fix two streams sharing one OTG
- Count planes, not pipes, in the surface check
- Promote DMUB firmware to release 0.1.86.0

Cc: Daniel Wheeler <daniel.wheeler@amd.com>

Alan Liu (1):
  drm/amd/display: Avoid per-entry long division in
    __drm_lut32_to_dc_gamma

Alex Hung (4):
  drm/amd/display: Test amdgpu_dm_dmub alt-ch apertures
  drm/amd/display: Test amdgpu_dm_dmub SET_CONFIG sync wait
  drm/amd/display: Test amdgpu_dm_dmub AUX transfer timeout
  drm/amd/display: Test amdgpu_dm_dmub fused IO replies

Allen Pan (1):
  drm/amd/display: Add debug option to force DP link rate

Alvin Lee (1):
  drm/amd/display: Add DMUB timer reference clock to ref_clocks

Charlene Liu (1):
  drm/amd/display: Set HDMI bypass earlier

Dillon Varone (1):
  drm/amd/display: Capture more diagnostic register state

Dominik Kowalski (3):
  drm/amd/display: Add DPMS-v2 init
  drm/amd/display: Add DPMS-v2 tx init
  drm/amd/display: Implement link_set_dpms_off_v2

Gabe Teeger (1):
  drm/amd/display: Fix two streams sharing one OTG

Harry VanZyllDeJong (1):
  drm/amd/display: Reject Replay activation on an inactive link

Ivan Lipski (2):
  drm/amd/display: Expose per-CRTC pstate method in connector debugfs
  drm/amd/display: Derive DCN6 DSCCLK range from DISPCLK

James Lin (1):
  drm/amd/display: Guard connector I2C transfer without DDC pin

Ovidiu Bunea (1):
  drm/amd/display: Use Z8 enter plus exit for vblank reserve

Piotr Maziarz (1):
  drm/amd/display: Decouple PROGRAM_CURSOR_UPDATE_NOW from dc and
    pipe_ctx

Rafal Ostrowski (1):
  drm/amd/display: Refactor ABM_SET_PIPE and ABM_SET_IMMEDIATE_DISABLE

Taimur Hassan (2):
  drm/amd/display: [FW Promotion] Release 0.1.86.0
  drm/amd/display: Promote DC to 3.2.409

Tony Cheng (4):
  drm/amd/display: Carry the stream and plane update bits in
    update_flags
  drm/amd/display: Add the vsync flip to the DC2 seamless update
  drm/amd/display: Add the immediate flip to the DC2 seamless update
  drm/amd/display: Count planes, not pipes, in the surface check

Wenjing Liu (1):
  drm/amd/display: Preserve bandwidth floors in overrides

 .../amd/display/amdgpu_dm/amdgpu_dm_color.c   |  21 +-
 .../display/amdgpu_dm/amdgpu_dm_connector.c   |   6 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c |  34 ++
 .../amd/display/amdgpu_dm/amdgpu_dm_dmub.c    |   1 +
 .../amdgpu_dm/tests/amdgpu_dm_dmub_test.c     | 283 ++++++++++
 .../bls_builder/bls_builder_private_types.h   |  12 +
 .../dc/bls_builder/dcn401_builder_internal.h  |  14 +  .../dc/bls_builder/=
dcn401_seamless_builder.c  | 482 +++++++++++++++---  .../display/dc/clk_mgr=
/dcn60/dcn60_clk_mgr.c  |  18 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c      |   5 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 192 +++++--  .../gpu/drm/a=
md/display/dc/core/dc_resource.c |  64 ++-
 .../gpu/drm/amd/display/dc/core/dc_state.c    |   4 +
 .../gpu/drm/amd/display/dc/core2/dc_core2.c   |  76 ++-
 drivers/gpu/drm/amd/display/dc/dc.h           |   4 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c  |  11 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h  |   8 +-
 .../gpu/drm/amd/display/dc/dc_state_priv.h    |   8 +-
 drivers/gpu/drm/amd/display/dc/dce/dmub_abm.c |  66 ++-
 drivers/gpu/drm/amd/display/dc/dce/dmub_abm.h |   2 +
 .../dc/dio/dcn401/dcn401_dio_stream_encoder.c |  15 +
 .../dc/dio/dcn401/dcn401_dio_stream_encoder.h |   4 +
 .../dc/dio/dcn42/dcn42_dio_link_encoder.c     |  12 +-
 .../dc/dio/dcn42/dcn42_dio_stream_encoder.c   |   2 +-
 .../dc/dio/dcn60/dcn60_dio_stream_encoder.c   |   2 +-
 .../dml21/src/dml2_pmo/dml2_pmo_dcn4_fams2.c  |  35 +-
 .../src/inc/dml2_internal_shared_types.h      |   1 +
 .../display/dc/hubbub/dcn10/dcn10_hubbub.h    |   1 +
 .../display/dc/hubbub/dcn20/dcn20_hubbub.c    |   6 +
 .../display/dc/hubbub/dcn35/dcn35_hubbub.h    |   1 +
 .../display/dc/hubbub/dcn42/dcn42_hubbub.h    |   3 +-
 .../amd/display/dc/hwss/dcn21/dcn21_hwseq.c   | 108 ++--
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |   2 +
 .../amd/display/dc/hwss/dcn31/dcn31_hwseq.c   |   2 +
 .../amd/display/dc/hwss/dcn32/dcn32_hwseq.c   |   2 +
 .../amd/display/dc/hwss/dcn35/dcn35_hwseq.c   |   6 +-
 .../amd/display/dc/hwss/dcn35/dcn35_hwseq.h   |   2 +-
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |   8 +-
 .../amd/display/dc/hwss/dcn42/dcn42_hwseq.c   |   2 +
 .../amd/display/dc/hwss/dcn50/dcn50_hwseq.c   |   2 +
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  59 ++-
 .../gpu/drm/amd/display/dc/inc/core_types.h   |   1 +
 drivers/gpu/drm/amd/display/dc/inc/hw/abm.h   |  10 +-
 .../gpu/drm/amd/display/dc/inc/hw/dchubbub.h  |   2 +
 drivers/gpu/drm/amd/display/dc/link/Makefile  |  11 +
 .../drm/amd/display/dc/link/link_dpms_v1.c    |  84 +++
 .../drm/amd/display/dc/link/link_dpms_v1.h    |  29 ++
 .../drm/amd/display/dc/link/link_dpms_v2.c    | 250 ++++++++-
 .../drm/amd/display/dc/link/link_factory.c    |  90 +++-
 .../link/protocols/link_edp_panel_control.c   |   6 +
 .../drm/amd/display/dc/link/tx/link_tx_v1.c   |  55 ++
 .../drm/amd/display/dc/link/tx/link_tx_v1.h   |  34 ++
 .../drm/amd/display/dc/link/tx/link_tx_v2.c   |  83 +++
 .../drm/amd/display/dc/link/tx/link_tx_v2.h   |  38 ++
 .../dc/resource/dcn401/dcn401_resource.h      |   1 +
 .../dc/resource/dcn42b/dcn42b_resource.c      |  82 ++-
 .../dc/resource/dcn42b/dcn42b_resource.h      |   6 +
 .../dc/resource/dcn60/dcn60_resource.c        |   4 +
 .../dc/resource/dcn60/dcn60_resource.h        |   1 +
 .../dcn60/dcn60_soc_and_ip_translator.c       |  15 +
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h   |  12 +
 .../gpu/drm/amd/display/dmub/inc/dmub_cmd.h   |   1 +
 .../drm/amd/display/dmub/src/dmub_dcn401.c    |  40 ++
 .../drm/amd/display/dmub/src/dmub_dcn401.h    |  39 +-
 .../gpu/drm/amd/display/dmub/src/dmub_dcn42.c |  37 ++  .../gpu/drm/amd/di=
splay/dmub/src/dmub_dcn42.h |  36 +-
 .../drm/amd/display/dmub/src/dmub_dcn42b.c    |   1 +
 .../gpu/drm/amd/display/dmub/src/dmub_dcn60.c |  38 ++  .../gpu/drm/amd/di=
splay/dmub/src/dmub_dcn60.h |  36 +-
 69 files changed, 2331 insertions(+), 297 deletions(-)  create mode 100644=
 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v1.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v1.h
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v2.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v2.h

--
2.43.0

