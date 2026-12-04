Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404774;
	b=RbGc90hYn7c1dmtIr2SXNH6OTThhzN6X3SIQx3y5erefZWt0YB1FwFUb87H2YR35uEWe
	 pZgsFY1ejXO/kS/qBio/zavCCwR0WLm4wb6R11iW4iwQgzs5TNaMA9OuRDtN5ZS1Y7yzz
	 WsqvkJjlzel48ozuxJcdhaK5bHhqmNPd6tyK3EovmRPeqNZqazJ3PS2GZ46sxqfsmiW/X
	 vEKZQ0Go+DJx5N7K6dM/vM4vC26g4+kawS9oAwi+czDEH/6BF9KSNvy2kiROHf/dh72wn
	 C3wzx9vcbaTgP4xtd1AF8SYF1yPDH9t9pLerhJoc9+jc+9hPPWJ3PsBmUsQq9TMpQYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404774;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nqyenAU89yA5PuDCvBOp9b1ehsSsZn3B36SZQIlC1i0=;
	b=PY8OJdhGUdxFLNsAFVcoNMeN63kft6b5z5UE41Hte1pmoXzkDoGmrt31yXtYxiFW+m+r
	 PWg87ZTynEP4+Zl9me6TipDIOeiY6Oy95V6M3bWfrT3T+lBCbFMmUZ7MGVjgr4xC5DWbe
	 1a/K8EjuAYeNDiMKWUAu47/teK1J0NgzrWGkbDybMUI6CPQk+b9S/c8j2OvrOgrK83+fp
	 ky6vaHQS36XFQS3YiJ0m4xlx+FrrZtqujdHExpi0lozaSD+I9sylRsMSvwUdQgHBrWulM
	 6ecZ5oNRP1yAcdT9oQkKOK4Mqx+4KnQ6lp0JcldBNaCR4YMqs+wZwiBkf2RRXVyEDiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqFLz15d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A522606A322
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 17:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqFLz15d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796404774;
	b=WraG75jaVeOXUMR/DQaPrkCrZSzHi6J+QFoqVSDIbYBrP0J1s4vRa12ugxMLTHsHKe7X
	 fDS7Yr4BtkQBaGSXjdAMUHHvrJPg7WcOwCNBDUCtKaVxrJ8+5p9JXMm1eBE388Jnqt/YJ
	 RhV/nxImpRCM/H9PIJDdYm+ZMNOYKLPUSMCcjxl3UIO3rdee5ddKB3HPK2jGwE/nEhffd
	 jXTU6kMO14ApJFVlXh24sr01h/bcaRZLtwSFEXfSbyuq8ny04HmUup6oZtUJPa9r2z/cn
	 wsxleAATcWgrs7JqGnKW3BWI4qy4hNc8A1x1PQiq1ibISYO2oDGiVCeug2xmyyfzm0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796404774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nqyenAU89yA5PuDCvBOp9b1ehsSsZn3B36SZQIlC1i0=;
	b=kdnw7mnK7ppRAwhtkgP76tybboOLTrNsVGLpiVxPUX8SqTjAM6Eov2vN3wTPQa+uTCbR
	 UIHkLHckXpDB3DEH+NkZrM7HORJ9Iwmdou5anY2UamVQijdVNnvU2jzZIngZIkLAD67iT
	 5ijpUMWNzm/1pf2OOYfRp2BdcWuIUeAkflIwc2l3sVop75aS7yQn+bDvlAX3pzw6eBtd7
	 MsmgX9jjc+vfSETbgltP+yezIJwbS7YQSTzOkucKC6xiNUA4mopPITb06mRSg9V1MlVpS
	 4IYaACGF+lmlrs7uuB76cTEAeQaWJee8lIgaChqo5SLlrur64t6vfTNh3443J41lKrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 605CE1F00A06;
	Fri,  4 Dec 2026 17:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404774;
	bh=nqyenAU89yA5PuDCvBOp9b1ehsSsZn3B36SZQIlC1i0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZqFLz15dgDGS6h0dmGQXNwQN4CGchAdlGpWdmEn78c2w8VlwixM/tOz0KESU6qcWi
	 vdFOj83MTRUgCjqyahZ6RaXfjNt1qLae1UpeRnfRoup+jpg/2S/tg1u5gxyKEtjZxb
	 s+30qO8uBsKRirsIYz6o0hNnUN6P3ZADZVDRegr0ujSbXYJUdZiSblYb4W93b3QEU5
	 bhx7dT2dZ+mQFZRrjeW9UIo+1wuoL9F1sENOYPdpjSTENOHh4vKeLq5ub3ZCtyT9u8
	 ZvEsDkhay3NGr6Y4ZzxCVRNJ1JARGAaj0LWcCduZea/Bkfnwz+/8vnsavZXx5moWZ5
	 AIVjHewc3jVoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2EEB4DBE6;
	Fri,  4 Dec 2026 17:19:32 +0000 (UTC)
From: Xuheng Li via B4 Relay <devnull+xuheng.cs.columbia.edu@kernel.org>
Date: Fri, 04 Dec 2026 17:19:17 +0000
Subject: [PATCH] KVM: arm64: vgic-v3: Use the minimal BPR for the emulated
 active priority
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
Message-Id: <20261204-vgic-v3-active-priority-v1-1-9ce5187224ce@cs.columbia.edu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSwqEMBBF0a1IjS3IR4V2K+LAjqX9JioVCTbBv
 RscnsG9maIoJFJfZVJJiNi3AltXFH7TtgpjLiZnXGedaTitCJw8T+FEEj4Uu+L8c+uN9W0Xvh/
 bUKkPlQXXex7G+34AN6RSp2kAAAA=
X-Change-ID: 20261204-vgic-v3-active-priority-5301356cb914
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Xuheng Li <xuheng@cs.columbia.edu>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404771; l=3171;
 i=xuheng@cs.columbia.edu; s=20261028; h=from:subject:message-id;
 bh=cXSoK0yLiAlnpzKeRMnlvIaBDuhjU/9BbwZIjg94KyU=;
 b=hTtsf5AXv071hbUMzKbEb+24OG85OlWQIW7L0LMb1TiJAytNyicyIH/xlP0OJB64nPIuLGn5M
 Zy5s2GHAm/xAFCHC0U82Eg93JRpzrb5uOFjGwSUaOZAyP/lPxLUYwnq
X-Developer-Key: i=xuheng@cs.columbia.edu; a=ed25519;
 pk=L1HVV+goqxYmEMO/OXakL6uf9isSpgk2QrLlFqyZ2Qs=
X-Endpoint-Received: by B4 Relay for xuheng@cs.columbia.edu/20261028 with
 auth_id=1349
X-Original-From: Xuheng Li <xuheng@cs.columbia.edu>
Reply-To: xuheng@cs.columbia.edu
Content-Transfer-Encoding: 7bit

From: Xuheng Li <xuheng@cs.columbia.edu>

When the ICV_IAR{0,1}_EL1 trap emulation acknowledges an interrupt,
__vgic_v3_set_active_priority() records its priority in
ICH_AP{0,1}R<n>_EL2. It first masks the priority with the group's
current binary point, using __vgic_v3_pri_to_pre(), and only then
normalizes it with the minimal BPR value. The comment above the function
says the priority is normalized using the minimal BPR value, and the
architecture agrees: VirtualReadIAR0/1() set the bit for
VPriorityGroup(Priority), the priority group for the minimum BPR (IHI
0069H.b, 13.1.15 and 13.1.16).

With a guest BPR above the minimum, the emulation therefore sets the
wrong bit. A guest that acknowledges a Group 1 SGI at priority 0x78 with
ICC_BPR1_EL1 = 7 reads ICC_AP1R0_EL1 = 0x1 and ICC_RPR_EL1 = 0x0 with
the trap enabled (kvm-arm.vgic_v3_group1_trap=1), where a GIC-600
without the trap gives 0x8000 and 0x78. While that interrupt is active,
the emulated running priority is the highest possible, so the guest
takes no interrupt that the hardware would let preempt it.

Normalize the priority itself, as the comment describes. The preemption
check in __vgic_v3_read_iar() keeps using the current BPR.

The fix and this message were drafted with an AI assistant (Claude) and
reviewed by the submitter.

Fixes: 132a324ab62f ("KVM: arm64: vgic-v3: Add ICV_IAR1_EL1 handler")
Signed-off-by: Xuheng Li <xuheng@cs.columbia.edu>
---
Tested under QEMU (TCG, nVHE host) with kvm-arm.vgic_v3_group1_trap=1:
the guest above now reads 0x8000 and 0x78, as on the GIC-600, and both
read 0x0 and 0xff again after its EOI.

QEMU's own GICv3 virtual CPU interface, with the trap off, also reports
0x1 and 0x0 for this guest, so it can't serve as the reference here. The
GIC-600 numbers are from an AWS c6g.metal.
---
 arch/arm64/kvm/hyp/vgic-v3-sr.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
index 2dfb5ff9db57..ef8f003cd52f 100644
--- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
@@ -669,14 +669,13 @@ static u8 __vgic_v3_pri_to_pre(u8 pri, u32 vmcr, int grp)
  * matter what the guest does with its BPR, we can always set/get the
  * same value of a priority.
  */
-static void __vgic_v3_set_active_priority(u8 pri, u32 vmcr, int grp)
+static void __vgic_v3_set_active_priority(u8 pri, int grp)
 {
-	u8 pre, ap;
+	u8 ap;
 	u32 val;
 	int apr;
 
-	pre = __vgic_v3_pri_to_pre(pri, vmcr, grp);
-	ap = pre >> __vgic_v3_bpr_min();
+	ap = pri >> __vgic_v3_bpr_min();
 	apr = ap / 32;
 
 	if (!grp) {
@@ -752,7 +751,7 @@ static void __vgic_v3_read_iar(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 	lr_val &= ~ICH_LR_STATE;
 	lr_val |= ICH_LR_ACTIVE_BIT;
 	__gic_v3_set_lr(lr_val, lr);
-	__vgic_v3_set_active_priority(lr_prio, vmcr, grp);
+	__vgic_v3_set_active_priority(lr_prio, grp);
 	vcpu_set_reg(vcpu, rt, lr_val & ICH_LR_VIRTUAL_ID_MASK);
 	return;
 

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-vgic-v3-active-priority-5301356cb914

Best regards,
-- 
Xuheng Li <xuheng@cs.columbia.edu>


