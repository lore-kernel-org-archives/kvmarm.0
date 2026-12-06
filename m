Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796592250;
	b=mpVVT948JREvg/pWK2SKaZrO2hURnMMU8owSRYT9mbmZCeu0fQ/HECCYSjZ6Kgk+l4SM
	 fKReM4kELUPPew7Y+JCRpczvP6jkp4QYkWgiio09dReLzIOUWa+CLBWjMmI6YQL3B+w8j
	 pM4ZXpJaODUV65sQRdMAKRCy0lIieN3iKxW/WJSF/6heB6x6dCvcJm1Joa9R33NlqauUd
	 8j9UWEkbEw4UqbcHQQECZRf8SSAhLjL5o9Bo0CFSnhUhlK681z1YZnFhzgB7GL7Wu8Dgx
	 eTaZpjEnzoJglka9j7+886YEcuXSj9u+X/NELsIQskMncLIQkNnacsyU4/j79t8aGXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592250;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hJyvZSDpJn6OASvYvkMsHCMrhI46Dwtwm/aG16ZtoQg=;
	b=L626oShGGaEnIngjx9HCH6PO3Z0x+kp7a6N3gaCaIBzaX4efAXco1RnxwYeLS8UWRQjn
	 xNYoZ9SVPv2Ulocp002Ezyxw1YVqhZ9yBCff+hqC/cd0lQCRyF1TAN/beURE99Ctb3cmy
	 2JZGydkdcQBS3QbseRlXZZcdQn1UZGuNUnWo2vldzEpT105P+VCgpmpIwI/OeZ5VhwmXD
	 cNzyzMbQLH8N10WtxHrYV9TVs4XeBE7bQtphTeQpQC2Q62ZPdktfCwcFYNQl7+Rihx5+t
	 nxRAPPflJb2FBxyCj0TFzawYJIxnLeNR9H1B7i+fiFK1gW4Lc1MQaHF/TGYCkzDmIWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfeUUbtg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D2C606A334;
	Sun,  6 Dec 2026 21:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfeUUbtg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796592250;
	b=iUOT3D+JZXNWCivdKnc15ecPdx1bBGGjOGXTZdFhRM5Yxx6zIllKwVXbkwAgL2I6XdFe
	 gpzq2sJTWiFYwlS2Z1BgSjk7Uk5orcOioJcbqhFY/5nTLENI+3qXq367lq/wYzSeSo4yg
	 GdP9baTqPVP+qY21z9gm0P0VdRY6CXPIDtSEYADRSStM+ttlyuGMyq8TIgYbTQyr/PbIa
	 TGszNpZzq8QqtnCX2ngaHu589urQEnFWw4vd4GQgsy6bU1jnNbZ0kfLEzHHPgUas+s+nE
	 ljEqqkHaAYAx7+pNxI4YlNoJ692XzAau+6jGIQUkmzSL/aPoIoEHTc2BE0EK37QzHwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796592250;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hJyvZSDpJn6OASvYvkMsHCMrhI46Dwtwm/aG16ZtoQg=;
	b=m/h7xoR9WSHTF+ep+KkJI74v6ylOlz9nnMcEsEFV6kZKJfJUuCz+TGiZxaVM6JSyzUBt
	 /WfmB+rG4UUZpTPswziD1cqh/NAFZ/kkXrGUAf49wKzsMZE/EKtonZ5rLH2fW4lzg6FWL
	 P6Mul8J6dTaa8um5X5Gci0hDBLH+qv93Oor+UANq8KI9M5oivrDsVVqH/sYvwfoD0zEmk
	 tpeQuMdYGGf+V2/m2sawX2bpiaC0ePomnoCa/2bFVH62d0DqOnWwY0B2os1tuDmXlcE93
	 dSfLgY9yIaAS1qMwd2tOKpD+d05t9GmMegZT560ZxTb0oTLOa3L0mY7ARrufwfbq0Xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8B1B1F00A07;
	Sun,  6 Dec 2026 21:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592250;
	bh=hJyvZSDpJn6OASvYvkMsHCMrhI46Dwtwm/aG16ZtoQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hfeUUbtgTLc/HhaOZFChKQEIVtQ5NoU1HkCIzzE/RaIriRvqDlhlZgzwk1qw275dV
	 olYIhs2Jz34N1FkmmKVguuMI/21vZm8jk8gwl9V2OsDjWXy0+iQTiYHQKb1f+DZieE
	 5f+KLWUE4LwirTLZ3biPHlnA0mRg2nLtlHjtELNqXS6uA8GSuIkP3K/5IRYknMeHR8
	 Mz1oNDLJuywP2N7K3RJeOX+y3tNzNGkwY7V8emQ0i8u4IZJpn4YpNb2InvGeBt7aAK
	 cbBKXGIbej7MzksXXl0m8zYMHgW0SuifPjGxQQulSWpz+i32HNRHRV393eWbSlec1t
	 jIwYhNgSvuZGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A8CD50967;
	Sun,  6 Dec 2026 21:24:09 +0000 (UTC)
From: Xuheng Li via B4 Relay <devnull+xuheng.cs.columbia.edu@kernel.org>
Date: Sun, 06 Dec 2026 21:23:51 +0000
Subject: [PATCH v2 2/2] KVM: arm64: selftests: Test non-default binary
 points in vgic_irq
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
Message-Id: <20261206-vgic-v3-active-priority-v2-2-5319af0896d2@cs.columbia.edu>
References: <20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu>
In-Reply-To: <20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Xuheng Li <xuheng@cs.columbia.edu>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796592248; l=4031;
 i=xuheng@cs.columbia.edu; s=20261028; h=from:subject:message-id;
 bh=b/iJvk0vpXfPzy/D8v1KhzdRnHEYQcIWtn6jj/xBWfw=;
 b=u5QhOZSgSqOeTYFhsLmjYlmzHAzpwUHkKfhbjae94LiX6i2RwzNDptKrVjb3DWhPQmlNmjKXU
 sj4OGAZGJkCCiHOpZAiifOkuRgH3j/fkNN//OfEdoqJ0lHSmQN96Ohp
X-Developer-Key: i=xuheng@cs.columbia.edu; a=ed25519;
 pk=L1HVV+goqxYmEMO/OXakL6uf9isSpgk2QrLlFqyZ2Qs=
X-Endpoint-Received: by B4 Relay for xuheng@cs.columbia.edu/20261028 with
 auth_id=1349
X-Original-From: Xuheng Li <xuheng@cs.columbia.edu>
Reply-To: xuheng@cs.columbia.edu
Content-Transfer-Encoding: 7bit

From: Xuheng Li <xuheng@cs.columbia.edu>

vgic_irq only runs with the guest's BPR at its reset value.

Add a test that takes three SGIs at priorities 0x78, 0x70 and 0x40,
first with ICC_BPR1_EL1 = 7, where none of them can preempt another,
then with ICC_BPR1_EL1 = 4, where only 0x40 can preempt the other two.
After each acknowledge and EOI, check ICC_AP1R0_EL1, ICC_RPR_EL1 and the
active state.

This mostly matters when KVM emulates the GIC CPU interface (on
ThunderX, on Apple M1/M2, or with kvm-arm.vgic_v3_group1_trap=1), where
the previous patch fixes these values. QEMU's GICv3 model has the same
bug (since v2.9, still in v10.2), so under QEMU the test also fails
without the trap.

Signed-off-by: Xuheng Li <xuheng@cs.columbia.edu>
---
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 89 ++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_irq.c b/tools/testing/selftests/kvm/arm64/vgic_irq.c
index 3cb85932ee85..2bcb7b5c2164 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_irq.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_irq.c
@@ -488,6 +488,93 @@ static void test_restore_active(struct test_args *args, struct kvm_inject_desc *
 		guest_restore_active(args, MIN_SPI, 31, f->cmd);
 }
 
+static u64 gic_read_rpr(void)
+{
+	return read_sysreg_s(SYS_ICC_RPR_EL1);
+}
+
+static void gic_write_bpr1(u64 val)
+{
+	write_sysreg_s(val, SYS_ICC_BPR1_EL1);
+	isb();
+}
+
+static void bpr_ack(u32 intid, u64 ap1r0, u64 rpr)
+{
+	GUEST_ASSERT_EQ(wait_for_and_activate_irq(), intid);
+	GUEST_ASSERT_EQ(gic_read_ap1r0(), ap1r0);
+	GUEST_ASSERT_EQ(gic_read_rpr(), rpr);
+}
+
+static void bpr_eoi(struct test_args *args, u32 intid, u64 ap1r0, u64 rpr)
+{
+	gic_set_eoi(intid);
+	if (args->eoi_split)
+		gic_set_dir(intid);
+
+	GUEST_ASSERT(!gic_irq_get_active(intid));
+	GUEST_ASSERT_EQ(gic_read_ap1r0(), ap1r0);
+	GUEST_ASSERT_EQ(gic_read_rpr(), rpr);
+}
+
+/*
+ * Test acknowledge, EOI and preemption with non-default binary points.
+ * Acknowledging an interrupt of priority p always sets bit (p >> n) of the
+ * active priority registers, where n is the minimal BPR1, whatever the
+ * current BPR. The BPR only decides which interrupts can preempt.
+ */
+static void test_bpr(struct test_args *args)
+{
+	const u32 low = 1, mid = 2, high = 3;	/* SGIs */
+	const u64 idle = 0xff;			/* RPR with nothing active */
+	u64 bpr1 = read_sysreg_s(SYS_ICC_BPR1_EL1);
+	u64 n;
+
+	/* Writing 0 sets BPR1 to its minimum. */
+	gic_write_bpr1(0);
+	n = read_sysreg_s(SYS_ICC_BPR1_EL1);
+	if (n < 2) {
+		/* 0x78 >> n would be outside ICC_AP1R0_EL1. */
+		gic_write_bpr1(bpr1);
+		return;
+	}
+
+	gic_set_priority(low, 0x78);
+	gic_set_priority(mid, 0x70);
+	gic_set_priority(high, 0x40);
+
+	local_irq_disable();
+
+	/* BPR1 = 7: all three have group priority 0x00, none preempts. */
+	gic_write_bpr1(7);
+	gic_irq_set_pending(low);
+	bpr_ack(low, BIT(0x78 >> n), 0x78);
+	gic_irq_set_pending(high);
+	GUEST_ASSERT_IAR_EMPTY();
+	bpr_eoi(args, low, 0, idle);
+	bpr_ack(high, BIT(0x40 >> n), 0x40);
+	bpr_eoi(args, high, 0, idle);
+
+	/* BPR1 = 4: group priorities 0x70, 0x70 and 0x40, only high preempts. */
+	gic_write_bpr1(4);
+	gic_irq_set_pending(low);
+	bpr_ack(low, BIT(0x78 >> n), 0x78);
+	gic_irq_set_pending(mid);
+	GUEST_ASSERT_IAR_EMPTY();
+	gic_irq_set_pending(high);
+	bpr_ack(high, BIT(0x78 >> n) | BIT(0x40 >> n), 0x40);
+	bpr_eoi(args, high, BIT(0x78 >> n), 0x78);
+	GUEST_ASSERT_IAR_EMPTY();
+	bpr_eoi(args, low, 0, idle);
+	bpr_ack(mid, BIT(0x70 >> n), 0x70);
+	bpr_eoi(args, mid, 0, idle);
+
+	gic_write_bpr1(bpr1);
+	local_irq_enable();
+
+	reset_priorities(args);
+}
+
 static void guest_code(struct test_args *args)
 {
 	u32 i, nr_irqs = args->nr_irqs;
@@ -526,6 +613,8 @@ static void guest_code(struct test_args *args)
 	for_each_supported_activate_fn(args, set_active_fns, f)
 		test_restore_active(args, f);
 
+	test_bpr(args);
+
 	GUEST_DONE();
 }
 

-- 
2.53.0


