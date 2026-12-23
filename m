Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996757;
	b=CHd/dpCPQisLF6ExcbUrfarJqpCibtwBt7ocTQZiCj55cxWtzMVCH6Ehu57b6JGZ3/xY
	 sptDUFIL9Uitc4ApRRx/X7zyTuhn8tlFPewSKmnE/tzIMO830wEHe/LsSVAHjLh7kkUpO
	 7qVCNcJllrIaWBHgDrGfq5QYKRqe5z4iXNeqBp1t2Tu8wzFgMQGFDuPZxkqM0PH33+Jql
	 91EAEebAqxrw3XttOMRdNn8Vssqu1nHZYIGHx4drUkmy5WVIaErmR3Jphk+rDQ1Mjsgir
	 rwq6IdOzxlgFemgLwI7c7sEwjY2Xe1zeew9QKzUl7N+KrgCOvhIei8CCodWIyNH0OtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996757;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=vGKy8kZhTxt0Q/6Nv/zQtP1IKfUEFTEtrqGMbYXgm10=;
	b=INT2YB4MqRnQelyMVzjy1yvkMk7HIZl7f+jXIFkFhb8fyfPPLIKxLUz0TE68lvfgtjod
	 9CYIQa3/tpCBD+ur8rtfadCuO6LXCQhbO2PVXky3jP59ey4zB6eNer/KHdOWmn/lifh4f
	 VLY0hfDTcH0tjgQj9RsHF3G8nML8fi3SLnDmGSBINfD2uQG+VEC5oDzPi17JlDZpTtwUx
	 4bgeGlNIrPSdb13iG33FOXDqPcWpLdUzGoVif7cPcC56ZjqwW4ojlkcU0RC6gJNBE9Mze
	 S6jLPBDuVCeZ4ZB+zwoUeirSM2QXjxFaeA8bJhOQ4RQsY/2vz6l52xTePhuf1xYzDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=D5hKfL3v;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81D4606F2B1
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81D4606F2B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=D5hKfL3v
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=vGKy8kZhTxt0Q/6Nv/zQtP1IKfUEFTEtrqGMbYXgm10=;
	b=D5hKfL3vCC9k9eS/ZDfEPbtxdrMGakb3G/9IPs88S27qGibgT+93sXSJvvBmFf+9GdCB3gf2h
	HCbv9VXUd13N5lIfXmnP6XJKly7qnu3uUYpEckR6ZqKE2/O3SA+mMFSYctmt2xzkhDQOcOIHde5
	T5C5sdJEdfPZ1Vh9dFINEE8=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZg5J69z1cyPd;
	Wed, 23 Dec 2026 11:30:51 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id A70F64058F;
	Wed, 23 Dec 2026 11:32:34 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:32 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 69/86] KVM: arm64: pvm: Handle common sysreg traps in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:17 +0800
Message-ID: <20261223032939.2588-70-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

A guest kernel read of ELR_EL1 traps with EC=UNKNOWN. KVM leaves the
run loop to look up the register even though the return address is
already in the vCPU context.

Emulate common guest kernel accesses to CurrentEL, SP_EL0, the
exception state and thread ID registers in hyp. Match the descriptor
path's privilege checks and SPSR_EL1.BTYPE mask. Leave other registers
and unsupported access directions to that path.

Advance the PC immediately on success as fixup_guest_exit() resumes
the guest without applying a pending PC increment.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 95 +++++++++++++++++++++++++
 1 file changed, 95 insertions(+)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index af56ea5eeb28..d6983ce60a79 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -23,6 +23,7 @@
 #include <asm/cpufeature.h>
 #include <asm/extable.h>
 #include <asm/kprobes.h>
+#include <asm/insn.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_hyp.h>
@@ -1132,6 +1133,96 @@ static __always_inline int kvm_pvm_guest_insn_read(u32 *insnp)
 	return 0;
 }
 
+/*
+ * A PVM guest kernel runs at physical EL0, so the privileged system-register
+ * accesses it performs on every exception entry and exit trap as EC=UNKNOWN.
+ * They are plain reads and writes with no side effects, yet each one would
+ * otherwise exit to the host for a full system-register table walk.  Under a
+ * timer-tick workload these are the hottest trapped instructions, and the
+ * exits alone can keep a vCPU from making progress, to the point where the
+ * guest never reports a quiescent state and RCU stalls.  Emulate them in the
+ * hypervisor and resume the guest instead.
+ *
+ * Advance the PC here because fixup_guest_exit() resumes the guest
+ * without processing the pending PC increment from kvm_incr_pc().
+ */
+static bool kvm_pvm_try_fast_sysreg(struct kvm_vcpu *vcpu, u32 insn)
+{
+	bool is_read = aarch64_insn_is_mrs(insn);
+	enum vcpu_sysreg reg;
+	u32 sysreg, rt;
+
+	if (!is_read && !aarch64_insn_is_msr_reg(insn))
+		return false;
+
+	/* Decode the accessed system register from the instruction. */
+	sysreg = (u32)aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16,
+						    insn) << 5;
+	rt = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RT, insn);
+
+	switch (sysreg) {
+	case SYS_CurrentEL:
+		if (!is_read)
+			return false;
+		vcpu_set_reg(vcpu, rt, CurrentEL_EL1);
+		__kvm_skip_instr(vcpu);
+		return true;
+	case SYS_SP_EL0:
+		/* Backed by gp_regs.sp, which the guest exit path has saved. */
+		if (is_read)
+			vcpu_set_reg(vcpu, rt, *vcpu_sp(vcpu));
+		else
+			*vcpu_sp(vcpu) = vcpu_get_reg(vcpu, rt);
+		__kvm_skip_instr(vcpu);
+		return true;
+	case SYS_TPIDRRO_EL0:
+		/*
+		 * Backed by hardware, since guest userspace reads it directly
+		 * at EL0.  Those reads do not trap, so only a guest kernel
+		 * write lands here; leave any other access to the host path.
+		 */
+		if (is_read)
+			return false;
+		write_sysreg_s(vcpu_get_reg(vcpu, rt), SYS_TPIDRRO_EL0);
+		__kvm_skip_instr(vcpu);
+		return true;
+	case SYS_TPIDR_EL1:
+		reg = TPIDR_EL1;
+		break;
+	case SYS_ELR_EL1:
+		reg = ELR_EL1;
+		break;
+	case SYS_SPSR_EL1:
+		reg = SPSR_EL1;
+		break;
+	case SYS_ESR_EL1:
+		reg = ESR_EL1;
+		break;
+	case SYS_FAR_EL1:
+		reg = FAR_EL1;
+		break;
+	default:
+		return false;
+	}
+
+	/*
+	 * These only ever live in the context, as PVM does not restore the EL1
+	 * state to hardware for the guest.
+	 */
+	if (is_read) {
+		vcpu_set_reg(vcpu, rt, ctxt_sys_reg(&vcpu->arch.ctxt, reg));
+	} else {
+		u64 val = vcpu_get_reg(vcpu, rt);
+
+		if (reg == SPSR_EL1)
+			val = pvm_sanitize_pstate(val);
+		ctxt_sys_reg(&vcpu->arch.ctxt, reg) = val;
+	}
+
+	__kvm_skip_instr(vcpu);
+	return true;
+}
+
 static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 					  u64 *exit_code)
 {
@@ -1153,6 +1244,10 @@ static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 	if (kvm_pvm_guest_insn_read(&insn))
 		return false;
 
+	/* Absorb the hot exception entry and exit system registers. */
+	if (kvm_pvm_try_fast_sysreg(vcpu, insn))
+		return true;
+
 	/* Hand the opcode to the host without reading guest memory again. */
 	vcpu->arch.trapped_insn = insn;
 	vcpu->arch.trapped_insn_valid = true;
