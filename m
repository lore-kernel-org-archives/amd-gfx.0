Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661E7606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 13:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.etsu.edu header.i=@mail.etsu.edu header.a=rsa-sha256 header.s=selector2 header.b=G7Cg01Ip
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E058A10EBAA;
	Thu, 10 Dec 2026 13:59:41 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11022119.outbound.protection.outlook.com [52.101.43.119])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C338B11292B;
 Thu, 10 Dec 2026 09:57:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k4F2j1eq/P8gJkNAgP8J+EGBg9PNfZemr0E1/341yfvHoMNDJ3GTRkZNtG84IvwakPXEMPaVl7MBhLcPcozAWRCDg0SpTgLS8cig/mvAvdswLjzsSi5FbSu8yqkLwLpOGqRR69cELqubvi+f+bTj/DuIWLU9E8+V2DmcUc3xtdDK099LXO6ZcxlE80y+YDQANDu8CvkT/tzencGaraeV1yxgxah+JluIoKnO3DLgRkcLG5YoTB2dkj4LQG1Eb9ZGLZzJdRnqAtCKV1R0XxFjp1nx2/uaN4GUYe6bX/qfyN402gLwEHSpYkg00I6XcJZzVkjGxXEYhkWPENMzWehm7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BZ2smKqDpLq8uxYTNhIqlWWXyDQ7zuesTCWy7NQD8DM=;
 b=A+CGjn9dt261TIn3FDVj32RQNOzDAYu56/M9SRJR0OoKO3kASb33hetzQQuXqqVjqoA8snQjYqUBK6o6qxbEfx5Fc5v1SfThCgblCfQMeydonnkCSoc+O6rf6UySZhrcRF/yHb3C3NNnTJC1u0XEBLoDNuyvCBFAv/f0g1DJN0hFdAll60YuQjM4X/NDMxOt/EtFhyCyzCCukBoi+RdfJsk1dVdKjwK8I98WzG4p06Sc5cIP/jOoSnecnFkYLRYTVp35nLBpIKCw8fVc6+99AveiFBswheS2PLTNJzdoLbFedj+Dz0ZvF3Kz2sqQLuHsabYer475RMZsr4ylSmosoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.etsu.edu; dmarc=pass action=none
 header.from=mail.etsu.edu; dkim=pass header.d=mail.etsu.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.etsu.edu;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BZ2smKqDpLq8uxYTNhIqlWWXyDQ7zuesTCWy7NQD8DM=;
 b=G7Cg01IpbjvUYXwRuLSUGL0hrTVf9SdUQPpkSCQv/yXaJr/wDSgxGAYThdCjlj06DRozAFUjOfiTBcu0gtQ/eoYknXBzKmtKCicvszuJLF86x7U1fKfNAfTlZUYVycfW4CtZQv3ydcqi9JCzTfYE40Jf7ptEsUygGInOY0cF8bIZsZ0Ke2WXQQwVuIHrzBBUFpeFk7AaDMEu4UTK3i23C37AofHQTp6itI9RvReg4x9jJxmW6lpUORQfW3tdlXh2CrCA11ysOO4UhJMckrh1D8G6iax+I7oFEIrzVODkFEWEiQHm2zZATx6CEnF45W+eyUGu613PqkPbUkwkQI+q7w==
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:24f::13)
 by MN0P222MB0648.NAMP222.PROD.OUTLOOK.COM (2603:10b6:208:382::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:56:59 +0000
Received: from EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab]) by EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
 ([fe80::273:2936:ba29:b9ab%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:56:59 +0000
From: "Horne, Joshua David" <HORNEJD@mail.etsu.edu>
To: =?iso-8859-1?Q?Timur_Krist=F3f?= <timur.kristof@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
CC: =?iso-8859-1?Q?Christian_K=F6nig?= <christian.koenig@amd.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lijo Lazar
 <lijo.lazar@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 0/4] drm/amd/pm: overdrive support for smu8
 (Carrizo/Stoney)
Thread-Topic: [PATCH v3 0/4] drm/amd/pm: overdrive support for smu8
 (Carrizo/Stoney)
Thread-Index: AQHdiIzMT6EvPuJW1kKOFz2IhQxXTg==
Date: Thu, 10 Dec 2026 09:56:59 +0000
Message-ID: <EA2P222MB06640465A94989C2F13C95CBE0542@EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
 <547f313c48d489d69585c40121189a586305ce6d.camel@gmail.com>
In-Reply-To: <547f313c48d489d69585c40121189a586305ce6d.camel@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.etsu.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA2P222MB0664:EE_|MN0P222MB0648:EE_
x-ms-office365-filtering-correlation-id: 3c9d2477-263a-4e10-0117-08df56a3eedd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|1800799024|786006|366016|11063799006|5023799004|4143699003|261009223027099003|18002099003|22082099003|38070700021|261026121527099003|261021121427099003|56012099006|261102123227099003|261026140227099003|10067099003|261028144727099003|261022105027099003;
x-microsoft-antispam-message-info: Jrtxtdm47YsXuWGLYE0/yaEuXoBkWIiHNQ3SDmyc8lL0WChBgUEUikmAFzGdaHpnKKs9V2O4Yi1nd3KcpgSVnKecblUSgT4CNo5tzHoCkS4ejahdtXsUdp8i8DHxX2Qbs94RjX6EJM+a+MIVmUfcDUrHtknqAT49QQKAXNUdGDJRw1JmSVzjhvmPtsOot+PxXrEs02XbtSbbsYUTQaw73kBSQaHCIeT6rbBnt/E+HND4SXrCfOQe7j1vZPiTl5Bt0CY2zpu+1KjSLwqvx/gGBS0Zit8uBj3FgXEsmbiJegZalci+xmvP2lP8dUA6Zk3zfcch9mU2Ho+D0wsU3mpM/xURM0wX3C8yI5FQhJFrYnwOO3rzIpKj4zhqTD5IblxDVrJsvH0Vyr1YE4gSBu9cmjfOuRJtT6mGFj7d+lSx0TMrENMtG9p85uGwO+NC7ELq92jxuV5tu2j1coxKFJJui+T/X6J3mKZst9wcqjynA/rDA5YgLgyf3Ods4TJTwAnHek98DkP1cziQDm3fxh76vWPIC1E7h5CQJ+h7YRTUnOpiqaFumAKLqkLzxvAMpOJKCHgUP/u7V36XhEDDE/IoQRJkCIxUbYpP97CwF9HN9glYpqKZAKfjfWz0HQQkOORx6qPZbq3drNQoGz8thNEceuPNc3V5Y5FOjrqvfuMn37o0D70vnRjbvKPLy8KpG/lCvco4JgOqnZYI5t4O85WfbBhwnLzogVOnglReJGLT9/I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(786006)(366016)(11063799006)(5023799004)(4143699003)(261009223027099003)(18002099003)(22082099003)(38070700021)(261026121527099003)(261021121427099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261028144727099003)(261022105027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?WqovwUQJA2Rn0O6zucYL+ujuQN9ryFOBVnXL84aqGi0gVmlKqOS0/tCRGF?=
 =?iso-8859-1?Q?D1NyZ/ot7CVnwUVRFKVeK1TGCQrjTCADWX1SN5f4A8E+nO+SkRIW9RtWCU?=
 =?iso-8859-1?Q?wdbzOpV/NGevR+jbTbUiDMhA7t5EPFMk8lR/J5/kzHKpGqXdP/WcVHeisl?=
 =?iso-8859-1?Q?KY8gJfU5GEOQCx+7ZH+DnSdu5/a64QKjjLlGe3/4pcwiZ53Wu7PqEuKXpm?=
 =?iso-8859-1?Q?2DMig0juUw7v5z4UruOApAW2w2nCbIA+/teAGzJ5ZavR029HOoAcF6/NDL?=
 =?iso-8859-1?Q?wLRjr9qJs3cprL846fSU8OZKjQ1rrwKS9xvePCdeTLGS0TJCPtXRncGxfK?=
 =?iso-8859-1?Q?f7ecKVrKEvzSIlbGm7KLuqLw5TWu6t2zbQ1xFayNsYO2uCstn6L+w73UOr?=
 =?iso-8859-1?Q?6jWxQkTEMVCxX093IiGxd0HfIQcn6WA66WvSY0rOSppUtB70UKdMVCjP0F?=
 =?iso-8859-1?Q?FlSXOhCpriyJGTIH3HPbEuzFocswA5Dfs3yz/sK31ceDe/jwiTe44e5HXY?=
 =?iso-8859-1?Q?ej4OL1SQkepBL8AZ4yYNCxA84Pykhky901W3ajP9wt+rwuOU72M76btNrL?=
 =?iso-8859-1?Q?G3f13YHkXybKo8j15+o4O5IqTN/w7Sy+amaPzrt89Sq5GX2r0I69HSQFIp?=
 =?iso-8859-1?Q?4XEN8vBX10FuZv0vMSSmtqa5PG3B8AADsg+5fMrNG4wO1T/2ezlFMMF1Xs?=
 =?iso-8859-1?Q?DDoOS0GdTYZXgamaeLI6TSUN6JxpigL/E+Pcpf96Vig7qfNSUpEW0xrx9G?=
 =?iso-8859-1?Q?rZ58r6U4UGvymxNten0TjxbSehJdtiFUBjJua2ojWJqwRE3tuJKSTaOYze?=
 =?iso-8859-1?Q?nhwgMZ0wq29X1tYc9in4DJy7ICefEZ0wUN9PwK4zP5vZIL6I99ub8FgFcL?=
 =?iso-8859-1?Q?CjNFPeCB5yI61d4SwSB2BvwFqjt2yJr8CZZtjLrBPvxbxxjOKPr84Pz2yd?=
 =?iso-8859-1?Q?TlsoNc7gUuK29ZCxs65l0E88nhN/IZth/VhtUc/4YZe0kEty2poWNTfQFc?=
 =?iso-8859-1?Q?v49s/+xVLhHmPKo6T2YA1wxSIqBySFRqX69JsoIdvL/cNuza1JGBRv5BeM?=
 =?iso-8859-1?Q?rCixyNi1z7GDUnibcNgVEKCe70bKqnwY5weLW7iJ11hvcufiUIc5W4Ks4M?=
 =?iso-8859-1?Q?EstsyKT7+HspexrFA70sjC6OHuFtJ+yNqDAzxCn30AoG0o0PTG3xwWhgrQ?=
 =?iso-8859-1?Q?nwbwCyU+fnkCKAsYXFN3HifqCfnOoybHs3DJB6XYWzvc2fGY1Axzzq/Dji?=
 =?iso-8859-1?Q?HMJul3ZJfNMDBbi//0ZfSdNFBtxMbSyIxuDDDDGrLAYmaENA3+GHhdSxYJ?=
 =?iso-8859-1?Q?QJEP/ajlDJ83cZMCTo8nhRytLXrn+m7Er56+mQPKEC6lxcgxsRz5zYij7b?=
 =?iso-8859-1?Q?CflBqshRDb2KMiSy2AOlNglFAsscMALBSTqCS/7Xsvy5UK4ZjIEvSP3aA6?=
 =?iso-8859-1?Q?CGZUtdQ9OlBnhot0mHZD7gg52ZTAWLzvPY39/3ozEfisZLbA76vA9vRios?=
 =?iso-8859-1?Q?FSiBOviJVE0xCkIQ4UMMA0bG7GFwNaRfZymVGdWYlZG7Obb4NiH3Zm0hCl?=
 =?iso-8859-1?Q?Q/kJ3pF5dQR7Itq9TyMqAQN+LwAh5WI9ZnQIRYCV4D3YHiGDnfEuauX+5N?=
 =?iso-8859-1?Q?wA0vEvrHpKnzKbGRPYtJF9qepm+/3TXV7cqEaY2++btYix2HD8l4ZkL3YW?=
 =?iso-8859-1?Q?1rJd1ZqBnqYlZyElp3ZKp1MELsXFCEhM0Esids2CTzRPbRFOR8SoSVsizO?=
 =?iso-8859-1?Q?uqrVv5uzACqU+UsnfpHONDYocUKllsDfq5/XhvIFs7gGSa?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: mail.etsu.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA2P222MB0664.NAMP222.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c9d2477-263a-4e10-0117-08df56a3eedd
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:56:59.6986 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 962441d5-5055-4349-bad3-baec43c3d741
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eTVn0n+NsDcuIO4hrxHw+leQ8/wu1C0tYn4AX1IOANVCXL0hJ8lFj9CXVp4H6K29TA+aJ81HfY+BW3qOA05gbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0P222MB0648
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

Thank you for reviewing my series. Sorry if the emails are a bit jank, as E=
TSU only allows me to use Outlook and it seems ill suited for this purpose.=
=0A=
=0A=
> Can you elaborate on what is the NB rail exactly?=0A=
=0A=
The BKDGs for Carrizo (50742) and Stoney (55072), table 9, map the SVI2=0A=
ports to the power planes: SVI0 drives VDD (the CPU cores) and VDDNB=0A=
("main power supply to the processor NB logic"), SVI1 drives VDDGFX.=0A=
smu8 uploads two voltages per graphics DPM level: GnbVid from=0A=
vddc_dependency_on_sclk and GfxVid from vdd_gfx_dependency_on_sclk. The=0A=
series only changes GfxVid. On my A10-8700P, changing level 0 from 787=0A=
to 800 mV moves the vddgfx sensor (SMUSVI_GFX_CURRENTVID) from 787 to=0A=
800 mV, and a reset moves it back. That GnbVid is the VDDNB request I=0A=
only take from its name; the series does not touch it. v4's cover will=0A=
say this instead of "the NB rail".=0A=
=0A=
> What do you mean by "Earlier APU overdrive support is clock-only"?=0A=
> Where is that support?=0A=
=0A=
The smu10 (Raven/Picasso), renoir, vangogh, yellow_carp, smu_v13_0_4,=0A=
smu_v13_0_5, smu_v14_0_0 and smu_v15_0_0 backends allow clock edits=0A=
only. The sentence is wrong as written, though: cyan_skillfish also=0A=
edits the voltage (OD_VDDC). v4's cover names them and drops the claim.=0A=
=0A=
> How is that different from overdrive support on other chips?=0A=
=0A=
Not from smu7 and vega10, as far as the code shows: like them, smu8=0A=
only marks the table on commit, and the power state readjustment that=0A=
follows uploads it. I have only measured smu8, though. Some APUs do=0A=
differ: smu10, renoir and vangogh send SetHardMinGfxClk and=0A=
SetSoftMaxGfxClk on commit, and cyan_skillfish sends RequestGfxclk.=0A=
So the line said nothing specific to smu8; v4 drops it.=0A=
=0A=
v4 will also include fixes for Sashiko's findings on v3.=
