Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970752;
	b=fJbAKw2Vdm5yq8oWV3RNWZFO2Yc8NJtyV9ZK4LaA1RyCmW6+d5grDik+EJE9/FVGCZ86
	 0UMBgaBsXAOPTjJzSaQafevDOb5BHaEUCV9ONsF/1r6oeHBRaIX0lvmu3NrPqbm/NSR/Y
	 pNpgvj3wXItfNJeMibE4EXGr1VRb53Xo27j56sqX1HSbVJToIu26Dk3GN5ta9Vi0Lyt69
	 SbPgdCk6Mgz9hFoC4E18A8H1YuzFtzdQU55x78+2CepyXHhR6Pl3wMYsn536P73hHcB9P
	 tUuf2K8yDjC3dqExdR8JIm0Qr/Sykd/gCz7vDDBkmErOOTAWwPZaW/30KueqDOOTpeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970752;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9JKFEeuQrd0a8R4ksfup6qJ/SlmjhP5W9FefQUOu9qc=;
	b=fIpA4zWEBrj7TErKp0U33kjyPT6Dz1mX1WH1P435Pq32c/iI2V3no6MznnN27oM6SLtA
	 SXDPDeHaSgjQQzJEMRyRXRfz3zjCaJWMKx/JX5ptc+th2wNkU0S1Ib4eQYRdpP5I3oqu6
	 SZHdXsa25UP47ew5ov6bmMGvc93h2FYEalj4V5mGldYWgFBwsBt1GtXC/pXcI3CNoeVuz
	 N4ZcplUnD2lDtkYfA9uagaPBoYW7LCFGCJG8hZE5OaZxudL9SVx7YfDcvpWGsdwWtC+Sj
	 nbqqEXEpHt2V8zIDhrdqHbwBfvam/qgFXGkeFsVL04dJiS0JoYd7+Mq/LvqCCLY4J8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/ms+NgN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9698D606A685;
	Fri, 11 Dec 2026 06:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/ms+NgN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970752;
	b=k4z87dJqSZF8jqNUeig2gmymuZeXFEAPcFpldggQ9XbOFilu1FD4tNuqQ7qyMjGW6eP+
	 W1Ql6EW4gmWw9vLYkSBcRUadSlxLsOP/q5BFsuHQXfyydyRqQQ/rr6N7aYwMjEXKydjJT
	 dKKb0e+W/2isrM4/sIbE+XmPotgLWgSSuCbIu9pzznkqy7qKkeiOXb6YSbfkShTgs9M+i
	 LaUrFDP4h8hZiL4Qg0kvE0Wm2iNddsmBlpVcUt0Kt9yT+gHJ1VoyM6aE1jr6bZLTNCbgv
	 MVlFdfr8DKsCIfOKDkkl7CM18LfTQxqFssM38h6XkQXGU8mnptUKPbfdVB5CmmPDSgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970752;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9JKFEeuQrd0a8R4ksfup6qJ/SlmjhP5W9FefQUOu9qc=;
	b=HjyKD3xuWC7dZX/ul6kSGMkzmZ52SsI0DEs8ZW6dCYoT/Z1Rl5teWRenCkg6ogf+Skd4
	 pCQvN6SeZ3Y4VWnh8V6zlKhZfwGq7s8dGqSPA+Vjso7+w6pKgy6pK2OtJP7bnOr4bLnem
	 Q+3gMKstD+wFIpGe0x6edXxHjPGK+AxxJj1FjcpsbKjDSPkUg+kunLKZs1LXnR9i5Yjcn
	 hN7F+i7GBCWean6MSTVpX8YcP2q+YrAKIHwwjEvj3k5lZQ+4hKHttnaeibiBM9kQ41YUE
	 RiH/r+QhmSnU18QMJ7sdrtru6rJDW+XbqI0rzle0nouLov5Iba0m2vlx8rBtGitQD6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 855A31F00A04;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970752;
	bh=9JKFEeuQrd0a8R4ksfup6qJ/SlmjhP5W9FefQUOu9qc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z/ms+NgN8HE1zSyjNwI9AYyxQA0uVFr3N6X53HwACBNntkd10LuyRX7Dag/G0vOyA
	 CmCHejfbz1JjWPkRXtczHPfRfi79twDsNhUZ0AYMX1UegwtbtZfBqRxyvJh4W5gfdh
	 tfZb0vaWqImQXpRMMFTBohIL9oC3ApxNLmF3pEAkQLPAsNyT9SFX6sJkNzx8BID+RN
	 sHg2TQDKSpSXJiZjoQ/6k0AOUoUbo3xPsTeIEEsKoR5o5BheWdY5MxRKcrEPn8ggS9
	 eA/2yVDT+UUlVg6RWxsduvtOXcfTmI4/5YiiOlM67n+/xdwgJ8GnjpMa+4g18kxb0p
	 8pe5goUkDLDpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4D165256A;
	Fri, 11 Dec 2026 06:32:30 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Subject: [PATCH v4 0/3] KVM: arm64: Require RAS support and fix guest
 RAS/MTE state
Date: Fri, 11 Dec 2026 14:32:26 +0800
Message-Id: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAPqYG2sC/42OzQ7CIBCEX6XhLIbSQosn38N44GexxJRaMETT9
 N2FJvZovO3szn4zC4oQHER0qhYUILnoJp9Fe6iQHqS/AXYma0QJ5TUlPb6nUYYRB4jgDU4U7xc
 NghlliLSUofz/CGDda2NfrlkrGQGrIL0eCjG1uGyKc3DxOYX3ViLR4v/miR95eSbYMM57ZUTHR
 X2e56OeRlTCUvM3pskYaxmzndV1R8SOWdf1A+fRqMsgAQAA
X-Change-ID: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, stable@vger.kernel.org, 
 Minhang Zhang <zhangminhang@kylinos.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970749; l=2599;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=2YHaT4Mi5YZRW//aDi+/Qy7glJp/o4ZvImCE1gaqZag=;
 b=EzDilHA7vzhnhLGvOxbLUUMWU9qR3BAMVLdeKkBe2QDbgAMT/W9KyDFGnfDTPe+9kBi+zoOwm
 S5HWc8rZc6OANtk8LkU4MANo35gdZjp+ECaZQZwIy0AsYXNnwRGn+I3
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

This revision retains Marc Zyngier's Kconfig replacement for the two
RAS patches from v3, and adds a separate guest-only VDISR_EL2 discard
fix. Marc's authorship and original commit message are preserved in
patch 1.

Patch 2 discards deferred error state when FEAT_RAS is hidden from the
VM: it skips saving VDISR_EL2 on exit and explicitly writes zero on the
next entry. The condition is limited to guest contexts because nVHE
uses the same helpers for the host. The userspace register interface
and vSError injection are unchanged.

Patch 3 is the existing MTE_frac fix, unchanged, with Fuad Tabba's
Reviewed-by retained. The three patches address separate changes.

Changes in v4:
- Drop the v3 RAS trapping and host_has_ras() snapshot implementation.
- Carry Marc's Kconfig fix requiring ARM64_RAS_EXTN for KVM.
- Add a separate guest-only VDISR_EL2 discard fix; retain host handling.
- Keep the MTE_frac fix unchanged, as patch 3.
- v3: https://lore.kernel.org/r/20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com

Validation on Linux 7.4-rc5 (fe6ff8d5d675):
- CONFIG_KVM=y forces CONFIG_ARM64_RAS_EXTN=y; with CONFIG_KVM=n,
  CONFIG_ARM64_RAS_EXTN can remain disabled.
- Built arch/arm64/kvm/ with CONFIG_ARM64_MTE=y and =n, including
  the VHE system-register object and nVHE aggregate.
- Native tests using the source-extracted VDISR functions passed 2048
  configuration combinations and 12288 original/candidate comparisons,
  including a simulated two-VM alternation. This is a fake-register
  branch test, not a real KVM or hardware test.
- No full-kernel link, guest runtime, pKVM runtime, hardware SError,
  ONE_REG ioctl or migration testing was performed.

The VDISR work followed the review request to discard state for
guests that do not expose RAS while preserving host state; its branch
tests used source extraction and simulated register accesses.
AI assistance was used for analysis, implementation.

---
Marc Zyngier (1):
      KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support

Minhang Zhang (2):
      KVM: arm64: Discard guest deferred errors when RAS is hidden
      KVM: arm64: Only clamp MTE_frac when the VM has MTE

 arch/arm64/kvm/Kconfig                     | 1 +
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 8 +++++++-
 arch/arm64/kvm/sys_regs.c                  | 3 ++-
 3 files changed, 10 insertions(+), 2 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25

Best regards,
-- 
Minhang Zhang <sesame_h@qq.com>


