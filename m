Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E9A606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.etsu.edu header.i=@mail.etsu.edu header.a=rsa-sha256 header.s=selector2 header.b=HHiP13gI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE508112B05;
	Thu, 10 Dec 2026 13:59:42 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11021089.outbound.protection.outlook.com [52.101.52.89])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 996C01129C5;
 Thu, 10 Dec 2026 10:25:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pAxos3QyElK55X4HQywzgtz1UuM6FcXLnbVVigrzLoT8xZm9K0HFz3JitiHfX9TciheFyesfVbef0pwWCXbFRuPCxv2PlDlIeDrEPqOsRWUfeZFhi1wCBPh0awPnBur3nwz4rZ/fntA2SC6cDAYADlmf3ATsVpxOt/9+Ygg0zqem6Hi+orPNMR4dKfpidgApWPAbRsNLU/Dwsm9CrfTmW0JLspRRg8Q+3cbeYPxLmCvpbkEDbhxlp9JBBodTuFvn4AxunZJ69oi0/RoV/P3dVy5NO31OmuFdmMl588DjdJ4+6C0xVJypZDSPHKUNJs/rtOCI5w4l3cwF8GOSl8pgmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K3WqkI1grAUskvuOpQV+Squu7XYzn9YvU5YC7yWWaTA=;
 b=HsARH1YX6SATRpsUgPabTEyXBe7WoqgRS+zf9SCeBSUjwIBTGPTV8YMwYIaITPuVpsHvA9duoU/EQt3P2v8gmKfi2ueaA+iBYDn+yqSwdHpMp7JxzdpnavLCI/4KA5auzNxPAx1tJSt0oDZjxNzJIib/RBIVBctDfLPTdt6QK5S03d6KP0OQaqm1ihDG2zsHSrwZJt1BBUvwdhDjQGjbT9i+BMZ4XlN0f+I2IdGVqPzsvgIQwBYkjNL9QZ4t8s1ZX9ij/nOtL6qtGkO979DsjvSHKyygmhTANZ5WaI+jqD+WO8g65np+yj4s1KIhMxGoiibiApnMtJOEY0Tf1BF7Rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.etsu.edu; dmarc=pass action=none
 header.from=mail.etsu.edu; dkim=pass header.d=mail.etsu.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.etsu.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K3WqkI1grAUskvuOpQV+Squu7XYzn9YvU5YC7yWWaTA=;
 b=HHiP13gIxfqjOVUOiJqeCwE7f7WVCvybLm9IK1R94DrVCj83XzrcY/0A5R87M8OLPh12MvlHlM3fgeWauNLeJddI9TiSC4ImZGmA6B9FCVY0I5Q14HluNDqkqtG99j+sOREzSTI9FXdRQ5jMsVhJ0h0fP/n9wfeYXDKjINkMvASBKDxxgQt0x5F4Ebilyyxhi6tvZ6BD2ETo7VzneLskEkm/zc1CwnhoPH5HR/JMtkP9fd4C3mzfFlvjKIjxHto3XH6JekDTlB5JZ38keI7GP0qHTTZ/RrWg5mO3dHlNqUbPGtneIPKTUEPu+tYWVagJsABWfL2i3BHrmzHmRKTjAw==
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:24f::13)
 by PH0P222MB0578.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:4b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 10:25:38 +0000
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab]) by EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:25:38 +0000
From: "Horne, Joshua David" <HORNEJD@mail.etsu.edu>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v3 3/4] drm/amd/pm: allow editing the smu8 overdrive sclk
 table
Thread-Topic: [PATCH v3 3/4] drm/amd/pm: allow editing the smu8 overdrive sclk
 table
Thread-Index: AQHdiJDMfqGBSijHi0mkahi3jiBRFA==
Date: Thu, 10 Dec 2026 10:25:38 +0000
Message-ID: <EA2P222MB066412A28EB5C78FF757CC65E0542@EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
 <20261205-smu8-overdrive-v3-3-46890aa116e7@etsu.edu>
 <sashiko-outbox-252163@kernel.org>
In-Reply-To: <sashiko-outbox-252163@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.etsu.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA2P222MB0664:EE_|PH0P222MB0578:EE_
x-ms-office365-filtering-correlation-id: ea56187a-1eae-4645-b004-08df56a7ef85
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|786006|23010399003|1800799024|366016|376014|11063799006|4143699003|5023799004|56012099006|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|38070700021|261026121527099003;
x-microsoft-antispam-message-info: nam1tprXU9/zHa/J4F3MILrfNBtPmYxxq0FIfDrLnDBY4oZddti2H/Hqh2y65wPCwPnrS2gphYFHhFfdDYDDDtkpeNyaZ7zDCcMxRNW05Xzs6FEUd5JxdSCIKEzO6GGl9G9JYA4paLmKp5UISV+XNJEY2LALzhrNqIgW8eqoUUmiwSzsrsY2Zh0F1+dhpnYWn9XK5+1wy7Kt0Z8lAtcXLBu1s7JnqOUkmruN7iPilDHZiiUdK5FKFFGr++u/0IOiHC+c84KdnxXDQis300kZ3ZFWC4ahvCxyDkoH0xLJEy6qVaUlLUhY8ng7bl7YblmpvH54WbO3s+xnYZaup5q9fkxuhZYSVos4b1GvjhTfl6crUqI+fXPLgO3uHNIT1Ew3Q4rJ2cW4fCKtKb9Yj1w65TYuOhJfz7FeC7CdssgGKp2+nNm69nmTKs8vkcCv1bhzk4DEebUfcyoF+L6tlLkGzrOt+yzFDig5/tecK6v2RlP1ocegUlC829owzd2yu6ga20oB40E5yBdUfI1lGumPi/HO2AjGGNDmSOccChA6DlE4ERTWVhtO8tlCGmO/gEjwX2TBpOMIZtDw/tawDReb9fyidugOPaYBhZ7oHE0vkumG/jpuAIfF5t9KksKGCMRqxevBmiSXQ9lEkWxk0rhuHO7+n5lpiZcVZ+8fJa0WnZs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(786006)(23010399003)(1800799024)(366016)(376014)(11063799006)(4143699003)(5023799004)(56012099006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(38070700021)(261026121527099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?QL1VZ5tt6VtXayAkR8FjCIek8jMq9KFKsE8TF+WEMTsnWOF32pDxT0AcY7?=
 =?iso-8859-1?Q?osh9yjh/u76bc5E5/Mchg33TOX30cCoCmqgSOQ/J8Et5ay8UXUIxt0AWu4?=
 =?iso-8859-1?Q?tQbKx1ERqpdWDEB2Hp5cBdlYdGjdExGEqHlix5dJQV7ZdhOK2ppvR2z0ax?=
 =?iso-8859-1?Q?eP9zLwFFbAcGpyusKfXlRyDmYD4rT3+ZLdQt/DV6odYCUTcndjgELXTqRQ?=
 =?iso-8859-1?Q?qVTdwLk0bxlztRNdCalV/uo3GGCSfI9fscllzwHszFAjStOkaWMsJ1XTMC?=
 =?iso-8859-1?Q?jGnWB2zUZQaCaY8m3oZkdA9bsTLgTXnPdUmZgxR+mkZXXN5/YWhKwxIEiP?=
 =?iso-8859-1?Q?uDK+ZVM9CtgRF+VrG48Y/pWqjrQJZD/FSLoBvSzNDzjy93BVlbvDZNetLD?=
 =?iso-8859-1?Q?W6GC3TP8RpuGCKoZdM8SgcZPKVMAhNBHK5ElwsZxLgKH//Bf3G/QO6WwpS?=
 =?iso-8859-1?Q?rRTbVl8FbHfMYS7/GMZngot3Oz5ddU4u9uhOoYDE5hUVAUzfpHIM4xUrKL?=
 =?iso-8859-1?Q?UEy5+wf2v5ynzDhf2N33V0qc1REUpeDVggcVqNmJLeLJcDgDHtx2a29HnZ?=
 =?iso-8859-1?Q?4dX3BpTDlv5sHd+UWvsHrZkDRghgIrf1+Ivvl6e0ChST/L5mOe0yQ319j0?=
 =?iso-8859-1?Q?8vtGYPbiY0EJ9o+BREh+wk5M77yubxtiUCzGfVqWQ4vvrn7QzBN/BFZ5k1?=
 =?iso-8859-1?Q?3bMeP3ER7XlPxjC1RNC/+gnho53AIlP/TVAIb8+H/K/sp7kvHtwclu+71L?=
 =?iso-8859-1?Q?fM5NtktxuenixFzbl6jvewi74jxQihoHvrlChS179j0esM6YSz6ADDN2Uu?=
 =?iso-8859-1?Q?X7Q/tE5SbXPyBzLiJOJruX28nSqQAyxRVi0Pav9aN9rHr9GECzM2E8lHbX?=
 =?iso-8859-1?Q?+balRm5WAHeiPr9mU/iOsJMtMji/jyDeJjhBqvFoICrET3NNYmWWFLelZp?=
 =?iso-8859-1?Q?SYmGyVUCO1sYLsfHTZIVNv+qZG6BYmYk9NZY7XpSN+omUNmUdU6JfctsI3?=
 =?iso-8859-1?Q?vtC2NrVuTsbV+uYrI1F71Nt/H3QRnkI+C4erQlHXf37EyxVc5kbn81txIl?=
 =?iso-8859-1?Q?TrDorCO/AXJKrozfvTssTRFde3YpnTRCzTNLmvq976nFlz6PQvJhJ7D1fu?=
 =?iso-8859-1?Q?XT1XjGkQp15rI+I81cuFBpXghcAsVgpxfHDVu+ngolC6PyefvJOUmnXqEi?=
 =?iso-8859-1?Q?k2wArkSLfdTHo5ukbaFqqzOodXN6wvF9Gmz7hPmGb0QBm/NGdfAm3GaKbh?=
 =?iso-8859-1?Q?TUYARbq0YbO9t6O5v1AgCA7Kb3P6GnYds9LAh+jdoZP8sKjBJabrVSePAf?=
 =?iso-8859-1?Q?sMBwJ2ixSLEoeJ4Hp5PPKgH3KSUXmkrvAOtD71vqdfTKZ48qFh0zLtP4qp?=
 =?iso-8859-1?Q?w+js2+VX2+75beeFlMqlWMKL/Lm3/3rI6+RphVWQ7MXQvVyBBuvTEkW2GK?=
 =?iso-8859-1?Q?n3+vBlaJXJFuxiN17bzbp/iHKcqOl5b5Ppy/OR2a2lUrxYUj/dGVfX+C0x?=
 =?iso-8859-1?Q?msWxwhGPZPsfAgdewTCOSX3cztBCSDiO3PU1Y192qkdDTAy4AS5NwKcW99?=
 =?iso-8859-1?Q?tqRMQaDDRyCH3wERMxA1fPq0KG65wvnXf2NTEAAgmJO25I37XXihKF8XaV?=
 =?iso-8859-1?Q?CzIVb6o6qIBF19L83kfFd9ix9GpEh3j0PqSFu+HLb6sMkjtCdf1JMCKX+m?=
 =?iso-8859-1?Q?pwL8DiA2lq4ssia+LjdY7RGJyASt9GWzYgYywg6u1aqmIvjrom99f1r74T?=
 =?iso-8859-1?Q?W+xxFlvg0mM1jRK5lvaw7In1tMs0MF1I0S7SpLBzaxrWPe?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: mail.etsu.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ea56187a-1eae-4645-b004-08df56a7ef85
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:25:38.7104 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 962441d5-5055-4349-bad3-baec43c3d741
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1VXR0aYBIIdoXp0cfWNe0w+/1PQJa6ythgQQEGI/48nnIPQlVGwCSNVQYGYRU8Afuk9OOfB2K5SsXNUZ06owrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0P222MB0578
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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

> - [Medium] drm/amd/pm: smu8_get_sclk_level() returns invalid index after=
=0A=
>   OD SCLK edits=0A=
=0A=
The index past the end of the table and the -1 are fixed by=0A=
"drm/amd/pm: keep smu8 sclk level lookups within the table", which the=0A=
series depends on and which this review ran without:=0A=
https://lore.kernel.org/amd-gfx/20261210-smu8-sclk-lookup-fix-v2-1-4e80d50c=
1116@etsu.edu/=0A=
A level above the SMU's enabled maximum can only be named when every=0A=
enabled level is underclocked below the display minimum. vega10, which=0A=
also sends level indices, bounds them by its table, not by the levels=0A=
the SMU enables, so v4 does not add a clamp.=0A=
=0A=
> - [Low] drm/amd/pm: smu8_od_commit_sclk_table() validates hidden=0A=
>   disabled levels=0A=
=0A=
This is intended. smu8_get_sclk_level() walks all table entries,=0A=
including the levels the SMU does not enable, and the power states=0A=
refer to the levels by clock, so every level has to stay above the one=0A=
before it. The case where OD_RANGE allows a clock that the commit then=0A=
refuses needs a VBIOS that declares an overdrive limit at or above the=0A=
first level the SMU does not enable. A VBIOS whose levels beyond the=0A=
enabled ones do not increase would refuse every commit. In both cases=0A=
the commit fails with "OD sclk levels must increase" and nothing is=0A=
uploaded. v4 2/3 states the rule in a comment and in the commit=0A=
message.=0A=
https://lore.kernel.org/amd-gfx/20261210-smu8-overdrive-v4-2-24f71f1ad13a@e=
tsu.edu/=
