Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796796625;
	b=PXGWf7msL0ZZ8JEo3OjgrbkUB64TR274MOAsM7uQ3hqz4HPoBtQGcKvO4mTlTaS8ETGo
	 SDdasmsDl/bONrOarZ5vyYmQKjwEUIt7Pa+pEg/W+1SIrdZOUY+jtQlQVB0uUK2fspdSU
	 4LmIhe14CpysCAC88wR1wTteiCMlZWhbj37o2PoeGgevHNr2DTvVUamxkDJ15lnnVWi9V
	 7UYu/9TeBw4jmlJn6H5FJ9qoukTohLqn0Fy1NGuwCHY7E9qrxAs0YFmv1vuWHJ2niOs/A
	 ej7pZSuXTNQMIjdQy7bv3w0AA3Rl/MlNxIadbtPyHO4yd4Tweajtkb/imepR6dWCKBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796625;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vuu5s6pVH01LgWEvD3Blf4yQ33AbApaRheHg2/KPUss=;
	b=fzUJHcS07vUesdEhb4NVQUBTUzOW0tR4Y6QOmd+lpCaxxUxg7vTfoj7qffkvP4EhTnQf
	 k4LroVtVDuenHe3Yq1/nZoSavKbbokARaOMxrS4RBz2VNovzRrnFdDDn0M9RRF4mwPo4I
	 4oc5lO9IvJy206/wYB63VVKhZmPHk2Et8+eEVwD2yzR3lVkRdAtFZutEotVvNR6J2r6ML
	 wGSOXHe1hm1+WD/L8IHw4fW+onfti0Gx9u0jReovL0XWl2Wa9M+Av4xfB0cxqlsZkCN96
	 +lfWwcXfTpXOVjFuFub64r4YhaRZSW45yyT2b0FI447TxndQsjTxWfqDJje9sKHSaPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2T+acwi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED67606A334;
	Wed,  9 Dec 2026 06:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2T+acwi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796796625;
	b=LcHUx3h0iWfqwZAYsqKgitIaBbAdiS4He2FZOJOCpU1Ot6baqS2dXrcC+yjMBbuk0qAt
	 puGxTp0oYJB+IBHRY/+4NkTFuCGjC0ZJ6pHqSvk9UIfSi/p8TAr6PySsf9dKx1iFW2vHU
	 3Z1K0ljz4f8GRfYxTY57gU3H3Fm0XdhypTuTHL/wxj3mVy6/DblqDpBPuK6OdcWLqehtp
	 qeetQ7AuYvMwbfGZuzMhX40DtARzPstw00lYPq5y3s7nFTbkwyW+jCMtYiKy91ehcsOZg
	 kpGjT6ZB6me29r+Y+SaMHwaui5/FiUJJQRuVTGBTOboeSvkKUOhheKT4rY3Dl43+iLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796796625;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vuu5s6pVH01LgWEvD3Blf4yQ33AbApaRheHg2/KPUss=;
	b=uXvAa+rNAOnw8sT2nGBy3SjC0AfAJqxHZm4kQHz5H1YNr24G9i4gg18wZSZ7bcKxD/nm
	 Dr+ea56ISH7S4n1KQdKyIjJinNlGsQSidrmAXgAhfGYhU3Gt6KsV+FwOhYNMSp/h//SEf
	 dgj0ILdv4R+ik4L0zT9rBN3xlVXqFhJccYuctv4cgY7k5QeYLCOiPo2+Cj8CrqIqwS0pR
	 H0z7AANCGb+uPyVojFsLFGXbVcMAC8/eA8QMU/hnpD3ZdXTFVa4oqnTHES6Oz6eRJoDK0
	 NucaU6lCgXqIzPDm9wt2PquHjzyzdAgzJb1Ct7/LeTTkZgHZZyvk4gXqdSkD6tWlIUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F258B1F00936;
	Wed,  9 Dec 2026 06:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796625;
	bh=vuu5s6pVH01LgWEvD3Blf4yQ33AbApaRheHg2/KPUss=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=n2T+acwi/6DDIbjKjnD1J6K8WwJMJfVp8ZdwsaKqIBGVI71tJdi0b78/QhvQPXbcq
	 hJ4PGwwfm1x3I8rw2DXpnK76alnfxUqExMriRN0l5J8pmV8LkCMZ6TnxiOnLwU8x73
	 Q1oYsxuNKs1plzCYQEHVZF8FtSgpX/OLuMmh3UE1rzfnCDoKJPE+2vnRffZpvu7o7p
	 sD1Ks0W4kwFdGqbMU21+WXIZYDfodXRnHoM6RGK1Tcgq2C9bRKCv5CDmdyjyGiLvZ3
	 e9/Xl3BK4IkEOJ/onSDlW56iEWbdC9tj2dKVaPsV67tlGDn29Xu3A66vWNC5BJfg9K
	 DCbQfgr/zc0dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DAF15174F;
	Wed,  9 Dec 2026 06:10:23 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Subject: [PATCH v3 0/3] KVM: arm64: Fix RAS trapping, DISR state and
 MTE_frac validation
Date: Wed, 09 Dec 2026 14:10:15 +0800
Message-Id: <20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAMfwGGsC/32OywrCMBBFf0VmbSSNNjau/A/pIo+pDdLUTiQop
 f9uUqhLd3O4nHtnhojkMcJlNwNh8tGPIcNxvwPb63BH5l1mEFzISvCGPdKgaWCEEYNjSbBfYlH
 VzjiuO1FD9p+EnX+v3bc2s9ERmSEdbF8azWkrKUEReh9fI33WX5Io2jar/szmmzNXS9kYp85SV
 ddpOthxgHZZli/2v9ER4AAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796796622; l=3735;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=ZyAoZnZv2JbDGj7YYl5YL4n5U9cZsloBbsaB/JSpaBc=;
 b=xC51s43NDmRGYI46I+h9bikw3zAEAinnTnmiDC9PzeRgBHv45adUFGuDCc/vYBe/bYgWyraba
 adw/4E3Hsn9CxoV6QBNfERq3DlcncFNFsQwrHIryYyFm89jWIEPkBas
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

v3 reworks the host RAS check in patch 2 following review of the resent
v2. The code changes are limited to patch 2. The cover still starts a
new thread and each patch replies to this cover.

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
For v3 the reworked check was object-verified the same way: the VHE
world-switch objects no longer reference read_sanitised_ftr_reg() and
instead read the copy populated at KVM init time.
The final three-patch sequence applies to the base and produces the
reviewed source state. No full vmlinux link, KVM runtime testing, or
hardware reproduction of either RAS issue or the MTE issue was performed.

---
Changes in v3:
- 2/3: Rework the host RAS predicate following review: VHE and nVHE now
  both read the sanitised ID_AA64PFR0_EL1 copy populated in the common
  KVM init path, so the VHE world-switch no longer calls the generic
  feature-register lookup, which is neither cheap nor safe to instrument
  from the KVM EL2 vector. The population moves out of
  kvm_hyp_init_symbols() because init_hyp_mode() is skipped in VHE
  builds.
- 1/3, 3/3: No changes.
- Link to v2: https://lore.kernel.org/r/20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com

---
Minhang Zhang (3):
      KVM: arm64: Trap RAS error records whenever the host has RAS
      KVM: arm64: Save/Restore guest DISR_EL1 whenever the host has RAS
      KVM: arm64: Only clamp MTE_frac when the VM has MTE

 arch/arm64/kvm/arm.c                       | 10 +++++++++-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 25 ++++++++++++++++++++++---
 arch/arm64/kvm/hyp/nvhe/pkvm.c             |  8 +++++---
 arch/arm64/kvm/sys_regs.c                  | 17 +++++++++++++----
 4 files changed, 49 insertions(+), 11 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25

Best regards,
-- 
Minhang Zhang <sesame_h@qq.com>


