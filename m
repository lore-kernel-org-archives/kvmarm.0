Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778401;
	b=lDM7fpF4xZAPki83B3Y2RRqUNH7+6uInQxTnev9q6PJqY6Wzp+ci5VdnZ8wEW5qMJXH4
	 ct9BJ2DYIoxmEIbccxyuA92VCKcpTV1/Dw7kaIBCp3VfgWEThV5AbulArEsHppgEMe8Rb
	 251vjZ+EvYuOA6KrHDLFAWvx5W26B3aGlnlZ4gEzunm7c9s4mTkHkvu0NoU9Gwdm1BKNh
	 s00imBBtGCXwoV2cM7zi4G97FXV+f0bbiTJcgqvgAost4nKTyKcIfMm5l8414VmJRePeW
	 6kT/dF2lqa+6ukg6Qsc/mKp4klE8h2GrFZDVZeCdD49cd7EYGonG3qmZk6Xc201zexQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778401;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WSWJwObv5eEgjUVINVQsTKGl45mqCNxPrrdZf3Lai/w=;
	b=TIHo+31S2xU9Jv9aN89b8qm41Ift9/uvUYvAFoO9CkIwGZIez/5VFhU3uTYXn2IuoWRp
	 NptJSeXFes/MqMYS9y2KHijmk5076NBgiYLCb7lrbyoRc2ZcrM7pPAWX6NxWFyT2WIVpC
	 VSxPHp41YUHdbDVRtpofV8255otzlHtZEHwXjTcJ4LMRVh7otyofai3WVtpgocyvJaam8
	 whs+jhPaGsJ4rgkJBGMFMiDIFHZTxWfQhhc4/vljhwLajLJK7QJlzLPMAX7iuNZRfeRLE
	 DgSNjUn8ljkx0i9TrDhc0P+Ry5y3eD+g7oPivIGBzxRShE6M04HI65zKphKfs1r8zHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N87xmF9B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C48606A31D;
	Wed,  9 Dec 2026 01:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N87xmF9B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778401;
	b=qkFw/HdtTRY1mZTzjBBickHou7DiqCfWA8oI45E2PhL7EbBYi/6v6rwFze7iEnYPA6Nu
	 HSEoz0EuCgZFIvDRnfiJN/mNvCGMOmZ6LYV1+YIKszWCh/GNyzAdR4Ofp+TiMd0A0yVHZ
	 uHU7NjaaUOGmmZOsQ/YVJsireVYgR3sFeTNhQWCsTs73gqXG5PNV5yZq5BJNn6cDj9ixx
	 2u4mOFoHTcC1HQUGPV4/rmbnohI9plp23UyXlix3P3VO0rpj+JhqBNmVLHJP+tELAzDuz
	 +EZSSKl2jHON1f3xc3bRL1/fy4bH3HWYWyDq0yG0LVHKB9SbCz076mxOUXpLcYiz3Hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778401;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WSWJwObv5eEgjUVINVQsTKGl45mqCNxPrrdZf3Lai/w=;
	b=0ieJz7C6HBzIEJXn97p23PZmwHpqmjZtAXsNiK22Vr1Fe7RwkzxTuSL2768i76zL0NPq
	 ZPa21tXpwO6vbHOgvLUOYP7E71KOnWDJfRP7fUyCSRvW9d53x4fYUkL6gJ3GsViDqLXBR
	 wFoc5Op42TZvnUiPV94Rpx6x8kAoDxhEogF2B+E1s9UBGYh09Mzhnka8028MhDEUiWc+t
	 l+WC4YU1QdvHRqsgt6+wGC/TEleJGEgC1yETw3bOWy5G8PtfQpm0eB9V1nSm7PVJOYNZx
	 ANGjicMmm0cLtPHoGW5/dvuiSffSvfKRE6Azj3+Aa7zCnyRsmEQBDizGMh6CHt91P3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F2EA1F0092B;
	Wed,  9 Dec 2026 01:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778401;
	bh=WSWJwObv5eEgjUVINVQsTKGl45mqCNxPrrdZf3Lai/w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=N87xmF9BHtDGn+t52vhhdf2VlKdr/gO9d+KKSVp/HAh8Cjcblqa5ZUM/8bTnpVM4p
	 LGpmg1Om62qdDSlr/qb9tE9G9ff3DjUtXbkPszPAgF0iF/HxtTFVrsW7Qtqjf//e+5
	 GpEfYvjvepeccP7QRaFIa1FxqCr/31MD9AWvpcKHjfca4PDhVl21nppgn+dlSha5BO
	 LUycUB2wcw3u2qpNTo+SAfC+XgcozX1qIwMo2HzafXx5DZnRN4NSNEG5zKZwVf1t69
	 Dh2q6QbtSFHaF0OkeGl1yI3tFbOymV2VIbxJlfaU4awQVFwBBbvrrkOWd+Sns8cVZd
	 9M3/v4OHl0VUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD3995164E;
	Wed,  9 Dec 2026 01:06:39 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Subject: [PATCH RESEND v2 0/3] KVM: arm64: Fix RAS trapping, DISR state and
 MTE_frac validation
Date: Wed, 09 Dec 2026 09:06:30 +0800
Message-Id: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJapGGsC/z2MwQrCMBAFf6Xs2YW4WFHP9upBj+Jhk2ztIo2yg
 SCU/rupoMd5w5sJsphKhkMzgUnRrM9UgVYNhIHTXVBjZSBH2zW5HT7KyDaiSZYUsRD+TZB9G31
 03FML9f8y6fX9bV/h3F260xFudfecBb1xCsNS9ptfbBEwzx/YQDORlAAAAA==
X-Change-ID: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778398; l=2927;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=VmXqA9FlLRsrv6OmqZwuNt0sHUfhtCgIfZcvHkvOjSI=;
 b=MOqvkd82ydCQpn+9yehzkCQdlQW5pC865ssciwfPPBWVMRacBkx3AoUirllC8qxZhs4Rq+e8G
 IPvKlxRWEJBBqHicpeMRUG78v0KWIEt92rpSlvWhCUNP7ojiDdewatg
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

Resending v2 to correct the email threading and submission transport.
The code and commit messages are unchanged from the previous v2.
The cover starts a new thread and each patch replies to this cover.

Previous v2:
https://lore.kernel.org/kvmarm/tencent_1EE9D143682071CF561664BC2FB95E0DFA08@qq.com/

This series fixes RAS trapping, virtual deferred SError state switching,
and MTE_frac validation in arm64 KVM.

Patch 1 traps RAS error record accesses whenever the host's sanitised
ID registers report RAS, even with CONFIG_ARM64_RAS_EXTN disabled. Both
host and protected-mode hyp HCR initialisation are covered.

Patch 2 is a separate fix requested by Fuad Tabba. It saves and restores
VDISR_EL2 based on host RAS support, rather than the configuration-gated
ARM64_HAS_RAS_EXTN capability. With HCR_EL2.AMO set, guest DISR_EL1 uses
VDISR_EL2, so leaving it unswitched can expose syndrome state between
vCPUs scheduled on the same PE, including vCPUs belonging to different VMs.

Patch 3 only applies the MTE_frac compatibility rewrite when KVM's
sanitised MTE field reports MTE2. It retains Fuad's Reviewed-by.

The fixes address separate paths. Patch 3 is independent of the RAS fixes
and can be picked independently. Patch 2 does not depend on a source
change introduced by patch 1.

Changes since v1:
- 1/3: No code or commit-message changes (formerly 1/2).
- 2/3: New separate VDISR_EL2 save/restore fix following Fuad's request.
- 3/3: No code changes; add Fuad's Reviewed-by (formerly 2/2).

v1 cover:
https://lore.kernel.org/kvmarm/tencent_7F4786FE41389F6D2DF278CF72951B9CD209@qq.com/
Fuad's request:
https://lore.kernel.org/kvmarm/CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com/

Validation:
Based on Linux v7.4-rc5 (fe6ff8d5d675). The host sys_regs.o and nVHE
aggregate were build-checked with CONFIG_KVM=y and ARM64_RAS_EXTN=y/n
for v1. The new VDISR code was object-build-checked in both VHE and nVHE
with ARM64_RAS_EXTN=y/n; the retained build objects match their logs.
The final three-patch sequence applies to the base and produces the
reviewed source state. No full vmlinux link, KVM runtime testing, or
hardware reproduction of either RAS issue or the MTE issue was performed.

---
Minhang Zhang (3):
      KVM: arm64: Trap RAS error records whenever the host has RAS
      KVM: arm64: Save/Restore guest DISR_EL1 whenever the host has RAS
      KVM: arm64: Only clamp MTE_frac when the VM has MTE

 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 30 +++++++++++++++++++++++++++---
 arch/arm64/kvm/hyp/nvhe/pkvm.c             |  8 +++++---
 arch/arm64/kvm/sys_regs.c                  | 17 +++++++++++++----
 3 files changed, 45 insertions(+), 10 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25

Best regards,
-- 
Minhang Zhang <sesame_h@qq.com>


