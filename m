Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA538606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beerstra.org header.i=@beerstra.org header.a=rsa-sha256 header.s=mail header.b=es4MNyZ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37D1110E952;
	Mon,  7 Dec 2026 04:11:46 +0000 (UTC)
Received: from mail.beerstra.org (mail.beerstra.org [217.148.134.188])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8624010E12D
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 22:30:20 +0000 (UTC)
From: Jeroen Beerstra <jeroen@beerstra.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=beerstra.org;
 s=mail; t=1796509818;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=tfkXnOIb4AXh4UrPZ5po0GUkItVh72HspLgrIrnywtQ=;
 b=es4MNyZ8X9qWdBUWKryvoSnMLQYpGWgsxObmOeDzvj8UUEWe0tdc+3BlACtGukdU3fVVrG
 dkB7X44LDJBDCrwcz45JtJsQIh3p5etTSWr3w2TheccI8AMVz/TEtWZrT0R6GqhoPlyUyR
 xAbmFeA8DMSTj2ASGQjTA0ma41LM+PBjbhKTdnLzfaEExjMgrO49BP0kX9FnhGhBkrSS5H
 8d/uOYsMFKVUimAOWa77t0HsFghCfPQ2Ee6fSw+SAnjmiaKTLaOH0qu6gSF4UvfRP0M/qL
 5p2laLNweM9/UkfIoFR+BY08GWOUnogLA9Lt0th1YincVW7zC1tRvc08GcwP9A==
X-MS-Reactions: disallow
Message-Id: <33652FC5-C83F-44F1-9339-E8DFCC417953@beerstra.org>
Content-Type: multipart/mixed;
 boundary="Apple-Mail=_362C3C19-732F-4C5B-B660-24105C728981"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
Date: Sat, 5 Dec 2026 23:30:07 +0100
In-Reply-To: <729A37E1-250D-469B-B89D-E24DFA4CABE6@beerstra.org>
Cc: stable@vger.kernel.org,
 regressions@lists.linux.dev
To: amd-gfx@lists.freedesktop.org
References: <729A37E1-250D-469B-B89D-E24DFA4CABE6@beerstra.org>
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Apple-Mail=_362C3C19-732F-4C5B-B660-24105C728981
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

It turned out 6.18.57 is also good.

I did a git bisect, good was defined as:
    =E2=80=A2=20
Able to boot into run level 5 with gem
    =E2=80=A2 Able to start a GNOME 40 session
    =E2=80=A2 Able to reboot the system cleanly form GNOME
    =E2=80=A2 Able to start and run a Windows 11 kvm/qemu guest with the =
NVIDIA card in passthrough mode via vfio
    =E2=80=A2 Able to cleanly power off the Windows 11 cvm/qemu guest =
from within Windows
    =E2=80=A2 Able to start the Windows 11 guest again after that
Bad as anything else.

According to git bisect the first offending commit is:

commit 4b963fddf470fc55838349bdca5e86e816e68df0 (HEAD)
Author: Long Li <leo.lilong@huawei.com>
Date:   Tue Mar 17 09:51:54 2026 +0800

    xfs: factor out xfs_attr3_leaf_init
        [ Upstream commit e65bb55d7f8c2041c8fdb73cd29b0b4cad4ed847 ]
        Factor out wrapper xfs_attr3_leaf_init function, which exported =
for
    external use.
        Reviewed-by: Darrick J. Wong <djwong@kernel.org>
    Signed-off-by: Long Li <leo.lilong@huawei.com>
    Signed-off-by: Carlos Maiolino <cem@kernel.org>
    Stable-dep-of: b854e1c4eff3 ("xfs: close crash window in attr =
dabtree inactivation")
    Signed-off-by: Sasha Levin <sashal@kernel.org>

 fs/xfs/libxfs/xfs_attr_leaf.c | 22 ++++++++++++++++++++++
 fs/xfs/libxfs/xfs_attr_leaf.h |  3 +++
 2 files changed, 25 insertions(+)

Logs are attached. Furthermore I verified that this particular problem =
does not seem to exist on 7.4-rc5 which was current at the time I ran =
these tests.

If more information is required I am willing to provide that. I realize =
this problem is probably very specific and not very common but it has =
been bugging me for some time now and these days it is just a matter of =
time before some critical CVE appears that would leave me vurnable and =
unable to update now.


--Apple-Mail=_362C3C19-732F-4C5B-B660-24105C728981
Content-Disposition: attachment;
	filename=bisect-6.18.57-6.18.58.log
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="bisect-6.18.57-6.18.58.log"
Content-Transfer-Encoding: 7bit

# bad: [2926d88bb7fc4608fd942453d929c39e4e5ec006] Linux 6.18.58
# good: [2ff600d29ee478d0a8d46ef8a58afb5e038fe692] Linux 6.18.57
git bisect start 'v6.18.58' 'v6.18.57'
# good: [d12c834b97c36e89fdfc0684a869c802c620a076] scsi: ufs: core: Move an assignment in ufshcd_mcq_process_cqe()
git bisect good d12c834b97c36e89fdfc0684a869c802c620a076
# bad: [7e54ed8a780c8151350c073f3a91ca1da52c11b0] mm/damon/core: cancel damos_walk() before damon_ctx->kdamond reset
git bisect bad 7e54ed8a780c8151350c073f3a91ca1da52c11b0
# good: [7d6fd507464821220a40a0e55f53cda862cc15bb] fat: stop reading directory entries past the end-of-directory marker
git bisect good 7d6fd507464821220a40a0e55f53cda862cc15bb
# good: [50144efd23ad9f939aed83ecbc83d4a12c8b9a79] xfs: factor out xfs_attr3_node_entry_remove
git bisect good 50144efd23ad9f939aed83ecbc83d4a12c8b9a79
# bad: [7ea3850b9ce005e70f502b308edb2d99ca074ed3] xfs: close crash window in attr dabtree inactivation
git bisect bad 7ea3850b9ce005e70f502b308edb2d99ca074ed3
# good: [4b963fddf470fc55838349bdca5e86e816e68df0] xfs: factor out xfs_attr3_leaf_init
git bisect good 4b963fddf470fc55838349bdca5e86e816e68df0
# first bad commit: [7ea3850b9ce005e70f502b308edb2d99ca074ed3] xfs: close crash window in attr dabtree inactivation

--Apple-Mail=_362C3C19-732F-4C5B-B660-24105C728981
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8



Regards,

Jeroen Beerstra

> Op 17 nov 2026, om 13:46 heeft Jeroen Beerstra <jeroen@beerstra.org> =
het volgende geschreven:
>=20
> I am experiencing graphics problems on AlmaLinux 9 using the
> integrated graphics of an AMD Ryzen 9 7950X.
>=20
> Last known good: Linux 6.18.56
> First known bad: Linux 6.18.58
> Still affected: Linux 6.18.63
>=20
> The symptoms vary between affected versions:
>=20
> I first noticed a hard lockup when I powered off my Windows 11 kvm =
session where graphics are rendered to a dedicated Nvidia RTX 5080.
> So the first suspect was either the Nvidia hardware or kvm/qemu. Later =
the problem got worse and I was unable to boot into run level 5 where my =
onboard AMD graphics for my Ryzen 9 7950X gets activated. At some point =
it appeared my system even needed a cold boot to get in a usable state =
as there were hardware errors unrelated to the graphics at booted that =
prevented the boot to continue that disappeared after a complete power =
off. I think this was with 6.18.59 and 6.18.60 but not completely sure. =
Currently with 6.18.63 the problem is: hard lockup when I power off my =
Windows 11 kvm/qemu session with the RTX 5080 in passthrough mode and =
hard lockup when I end my Gnome session in Linux that uses the onboard =
AMD graphics, so my primary suspect is the amd driver. Because of the =
hard lockups nothing gets logged, but I=E2=80=99m sure there are ways =
around that.
>=20
> Steps to reproduce:
>=20
>    =E2=80=A2 Boot into run level 5 on AMD graphics
>    =E2=80=A2 Reboot
>    =E2=80=A2 Lockup
>=20
> I currently use 6.18.56, which does not exhibit the problem.
>=20
> These kernels are built using rpmbuild from unmodified upstream
> sources, without additional source patches. The RPM spec is based
> on ELRepo's spec, with local changes for Secure Boot signing.
> Secure Boot is enabled.
>=20
> I haven=E2=80=99t changed the kernel config or firmware in between.
> My setup is:
>    =E2=80=A2 AlmaLinux 9
>    =E2=80=A2 A custom build 6.18 kernel with secure boot but without =
patches or other modifications
>    =E2=80=A2 I have kernel modules via dkms for: zfs, nvidia and =
anbox. However the nvidia modules are currently completely disabled at =
boot.
>    =E2=80=A2 System has 128GB RAM, a Ryzen 9 7950X and Nvidia RTX =
5080. On the Linux side I run the standard Gnome that comes with =
AlmaLinux 9: 40 on the onboard graphics for the 7950X and at the same =
time Windows 11 via kvm/qemu on the RTX 5080.
>=20
> Willing to provide further details if required or perform further =
debugging.
>=20
>=20
> #regzbot introduced: v6.18.56..v6.18.58
>=20
> PS second attempt, didn=E2=80=99t ment to send a HTML message :(=20
>=20
> Kind regards,
> Jeroen Beerstra


--Apple-Mail=_362C3C19-732F-4C5B-B660-24105C728981--
