Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B30606A337
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.net header.i=alexander-zorn@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=EiGAPE2c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6357010E515;
	Wed,  2 Dec 2026 10:49:02 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0555410E397
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 12:57:57 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796129876; mf=PGFsZXhhbmRlci16b3JuQGdteC5uZXQ+;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:YqS0rXLQD5/LMOc/XBxMCEESow2c
 8/VG17KBcH4arT7TVujO3J+eeSB3QNTYxCeG62qHTmYxMJTl6i3H9sZfy7fXO7a+I51jcGYZavX
 W1JTKGCFeUdWXLWSuGMpLNMIOdYkQLT6f4KbBny+gaH1QTncU1Zdt1kpSd4jf3SvlPH1Aj70zG9
 VdtNPCNBYhT9o8NT9yyqALxZEfkiSxU/tEFjRsg/4pu6IyV9kYlLVOiwrbkT3PCPc8bBRqLZyDn
 3aWpfqFeuUUl4vCnSfSXMkv+4czoSTsrrjC9TKE7Sx5JtEu6K3FSB4/5sfG7zzIk1JzBdSs/12g
 Hws55Zpa+or9nA==;
Message-Instance: m=1; h=sha256: W+m0KC6gM6RKJf92BFUfFhw7crlDWhyrs5KhUjze5OA=:
 wksOPCsAVw6dxwABfViB+MyaBzPiw6KaP7R1vg5kxUc=, sha512:
 RVHBNcof+oUShOMP2NBCLVqEdx7vt6JfB7MOjGb3N45xDaikQWQ4Z70+hAtX2z9SQdO++jnBha9INLaxlvI+RA==:
 OR9wxHZBu1OL0a5DOPchObzvOB8PK1u6nzr36YKTs3YThA5P/8E9qYZ1gJQgnO3Siots1kcVNrQLHn+MEwhQRA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1796129872; x=1796734672; i=alexander-zorn@gmx.net;
 bh=wksOPCsAVw6dxwABfViB+MyaBzPiw6KaP7R1vg5kxUc=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=EiGAPE2cGoUcEqu1Ye5bQJHyvKw+d9zNZwblyb0L5WNTAZmt7MCnBnCMkxr6RRa3
 MMXGzgxhQEJiGHKENdYFZivz/VeUsEur7YAJBhymphlFbUyXnxjWPQxWJcaoU2RjE
 XX0qB/utr6ubE7Us7XE1lBLD2XNTkVrmEyuMNupSR/ikpY3Q/d/blvWLFK1FZbmlt
 zwFPC1PzeHHBD6rHfAGZ+0OTFIhMFjTDymKeL631J4lFXDtkjz+y8xN4xrNinJGtt
 E2Er7JMu1GzE3mrYHkW4tTH8M7A3M1XfPCw4x5fgFPqX+rzOLrFHPkG4RHD4rT4SJ
 MSKt/xoVKE6pq4folg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N6sit-1yYeQp07Bv-00yY0n; Tue, 01
 Dec 2026 13:57:52 +0100
Message-ID: <94251643-4459-422e-9955-fe71dd9b80cd@gmx.net>
Date: Tue, 1 Dec 2026 13:57:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Black screen after splash with Linux 7.0 on MSI
 Creator A16 AI+ (AMD Strix Point + NVIDIA)
To: Tylor Pater <tylor@tylorstech.com>, regressions@leemhuis.info
Cc: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
References: <3b5586d0-b973-4984-9fbc-43c9ab960d76@leemhuis.info>
 <088fad53-fb61-4513-80da-d0067da5c217@tylorstech.com>
Content-Language: en-US
From: Alexander Zorn <alexander-zorn@gmx.net>
In-Reply-To: <088fad53-fb61-4513-80da-d0067da5c217@tylorstech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:n8YSEHNwG04Gqgc3VGFJdmEEMWRiBiRSQ931u46p3FUVoKnTxMr
 brKeVtIkskchoI5Urw880+R8I3jYJ05459hRn6mLIzE0mfs8dhgAc6aq4ZSz81ZcWcR0brj
 y0lXHQFN/uYRPGbtEAGCCOjEkOGuSpZIQ2luqbsbRl4D2t9n2xEPxW78wIV7TBCJfjasV/2
 P5bsR9PgLtF2rtDUjQwcQ==
UI-OutboundReport: notjunk:1;M01:P0:DgmDzxe/EYk=;G26e+6Oww/Anv756/0Mr1SdvStt
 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
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:49:01 +0000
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tylor,

as far as I was concerned the problem seems to be solved:

I added this to my bugreport:=20
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2162369

I am only a stupid user with AI-Help and a degree in law, so I think I=20
can give little help furthermore.

CU Alex



Am 20.11.26 um 03:52 schrieb Tylor Pater:
> Hi,
>
> I'm seeing what looks like the same issue on an ASUS ProArt P16 (Strix=
=20
> Point 890M + RTX 5060, Samsung ATNA60HR07-0 OLED eDP panel). Panel=20
> frozen on the boot splash on every boot with 7.3.4/7.3.5; 6.18.60=20
> works. System is otherwise up (SSH, compositor running)...
>
> On the failing kernel eDP-1 replay_state is 48 and psr_state is 0; on=20
> 6.18 replay_state is 0 and psr_state is 6. Booting 7.3.5 with=20
> amdgpu.dcdebugmask=3D0x400 (disable Panel Replay only) fixes it and the=
=20
> driver falls back to PSR. DMCUB firmware is 0x09005700 on both.
>
> Might be worth trying amdgpu.dcdebugmask=3D0x400 on the MSI to see if=20
> it's the same Replay issue?
>
> Full details, logs and dtn_log dumps:=20
> https://gitlab.freedesktop.org/drm/amd/-/work_items/6174
>
> And I saw this issue across multiple distros as well.
>
> Thanks,
> Tylor Pater
>
