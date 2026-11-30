Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028514;
	b=WE6tmBHKv5xht/aa6eJBOj8sExQyJxZe+GSmoO7/WNwVQVSOkYiwW9seBcFEdD2p681x
	 ZN21eO/dadcJygW5lMJPm3IsrLZcqzd6hjGYeXa7jcDvtj1wkuXch3NhdD4avyhC69XT7
	 wt6joN2v/KgdMGH1ReX7rE/R3KM/r6VEslsd9Z3k4gyD4d3x61iTz1oajm0svsuDt4UBb
	 qg+YDYuDDXFffnL/A5EYfd0xCUbd12mfsltitGY4x5ll80TUxCcob3hqoDyXHD9Ea8yZI
	 NgvqsGotvQ/8HjQ52Bo62+XT9zZ9y+6maid8Att4KWYBNEMigoUHd7Umny3sfXgCNAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
	b=1FZlq6H6taZRce8tXgkkRHRy07H/AdCivSRUNtC7kDW4I4XvlaRlN2Rp318HRnoCvFsE
	 4lAQ6EP1aiJvY6ijSLoaLpzSWS9zwcWXhdcSjHldl3px1+vZqKDjJhseZOAaAKu4wiw7j
	 YWNKuAIO/ty5wIjLShPnx8nW2jtCDf1F9+/js0IapwVaZrfjhsdWLbuGbwOFRy5VSAASP
	 P1oZVVIu06eGWhDJ8n6FoO+YGIttW4I9mhPTpEaSYzPaFZ5Txe8s9/8pqGWg7OeivYI6i
	 LV8564JxHQvbdCafUPIDzDlIpFdnzrMtJon6fstQ/HOfqgP9gKoBDefciah8udopjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=a7z9Tg3Z;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244F0606A688
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 244F0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=a7z9Tg3Z
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6409723f8f.2
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028512; x=1796633312; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=a7z9Tg3ZFUupO3lBc9Kc/CjZXkoqnvyMQtoaqHwi05shYy2jPqkIMLjTta13gFcT2N
         /9wyc22Oqdeli0T0IAMjr1bnio9o+VmCwgc5RAipeOj9B74CEsNeuno+HZpTW0O8YB3a
         WAWCp6xNnqNvx2LCs0pAmfD5kmXAmfdqLgPXk0oaHnncweZyrSYlvWwyUZRHBXQbgRV/
         YmFC7wpSbWeJLG3gOoCGLngmlNNYpWq2XAFP9bGUEFde4OwmARNG4uZ0T3a/SEkPRPmo
         WV+yv2ZqBfgw+txas5doevMfP3ni5RqEDFGqCCUM13ShVlrWuDRx4V8Pg/UgaW+nqbTS
         aiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028512; x=1796633312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=iZVT6KzVsvPYz6VTzPuwR7r29tueYpjXOT7DDYjjLjTyuUX+0epqEGR39pCZvSfW5Z
         DLNqJNkdX17cYBqYJXWNGM82vDDf7K3GamQoctlZUbVX6WgnWaoEcKohCkXaNexANRPF
         4KVLjHFceMRWNHNzj2in4bfiS2TxWs7QI5NEYMAFDbHgVnL41c6Ph3q4jZCFDdJM++8X
         Jvm0PHZCTDPEMWPK9/pSyk5hXOykQOUsKhyXs/zIkwPFYB5mrqzsceaLYjp1TVKrt3o/
         CdqdFM6ggWI/50i0TLnyNx5OQGNgNOSfXv63tBu1vV1775kweCD05dRna+HwTABKTZdY
         SavQ==
X-Forwarded-Encrypted: i=1; AL+hErGSwhE90+y9LwM8K7se5Ah2JMfhu1WVrELIIDRrEdT2VG8Lxx0Gow9/Ej8hSGMXqI7FHf8J8Js=@lists.linux.dev
X-Gm-Message-State: APuU4Z8aL1kmWrChVa3z6Juqkj+io8Bl9TyCdIhFP3fPrkS7jWyANG//
	5ofkLDmnhREP2rrIP9T1MijQNedKF8IUBm8FHDnSIWAIhh3MPox61EnJvSQx4hmu+20=
X-Gm-Gg: AZFdTZePPWiebWMye/lzJn6aEZ8jQkvaF7T0p0Id0G3t6e7CDFyBZf3gSgDnJ9EdD97
	Wa72Qjh2XnwuJCU+JTmMXGQolCFpjHlbODvK00M6rEOJ/vf4COo/d0Jj5Ejubw/pzxG8x//lYbB
	tehwtUw8W+3ggrZgoJUD/vl8d4TfABTT+4rbEYmNlTPtROrUvvY9fOdeJYx62ACqkrtJJ9iNC0S
	RYiZ7ECOhexeUCoyyW9jBY5BlNt1Mm1cNGqilGyKIRaWlg0lxnSLVrxMq4r3s8aALZZ8JpYwoSR
	YJn44Pd8//pb/2b/owWN9Xi0kshcG/Tqp5mfQQSjmizDOUaRJLGqPO61UB8sHoSSRDWuF9p0fiJ
	Idk339kg2k60f2qvsFhrM1X/CQelX8CHWBVH0ecvo03vnzoBuJi2qY7vemdcggj13QJEmg+JmPL
	yN0s+J1BpkvYQpvbiLgRWbqRXcruCypv7lNIHzE5LaJ5p0nXvXzhRE8qkQbIGaoV46yU4WmWqPT
	45VEUESNe351yDffEyX7JYdO+pz9ThnbEAvA2jvHS/ItPx8rJmRVF9PRS7ywnW+s3uG5bNO978c
	feJcm7dZl3MIEbRiHKg=
X-Received: by 2002:a05:6000:2f87:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4abb5144ebdmr62647432f8f.30.1796028512349;
        Mon, 30 Nov 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm52857691f8f.15.2026.11.30.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:15 +0300
Subject: [PATCH v3 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
 resetting a vcpu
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
Message-Id: <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
changed the reset to only clear the general purpose registers, SP, PC
and PSTATE, and later commits moved these three registers to the system
register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
Fully zero the vcpu state on reset") fixed the FP registers and the
32-bit SPSRs the same commit missed, but not these three.

The impact is that the guest that boots next can read the previous
kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
also returns the old values to userspace, and a rebooted VM doesn't
start in the same state as a new one.

Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
when a protected vcpu is turned on with PSCI CPU_ON.

Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..a40f434b64f0 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,9 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	/* NULL on s390 */
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +793,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
 	*vcpu_pc(vcpu) = 0;
 	*vcpu_sp_el0(vcpu) = 0;
+	*vcpu_sp_el1(vcpu) = 0;
+	if (elr_el1)
+		*elr_el1 = 0;
+	if (spsr_el1)
+		*spsr_el1 = 0;
 	kvm_reset_fpsimd(vcpu);
 	vcpu->arch.ctxt.spsr_abt = 0;
 	vcpu->arch.ctxt.spsr_und = 0;

-- 
2.53.0

