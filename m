Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374107;
	b=s2aYh8IJgIIm88qN6OCjjZiUOp0hpdQQz6F6moLsa6FgTUXA8+exzOtz5x2o7sWb16Vf
	 Uwd1aLcZTTAK9fLYfg//PdAMtp7k33Ovij8Qd1tLlPsqrv3Gj/i0Dg8XPsPZe5Plwosst
	 /SiaKAmticccYzLkzJO1xoB1i0PZer492YkxMb5nU+r8MfENkJJuCvizlALk21YNje/DP
	 pe4BE1B0lEgcJ92arnv8HDdqvgFRpUvmemTegFWyVNuu70ny33Sx/VXE2ScevNibwHVW+
	 J25iPUSgQUw688rttGJUYWjI33YGoJOPKOd7Ed3v1KIhXW7RCWaBnq+Ah2WfeThQtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
	b=N6SUg1QoXzRTPZBQR43HYamwrJLQU9c6WLpghfF0VP1qY3qgNbvBR930WCLr2IRp4fmQ
	 Q5W4UwXUUvI7i2flOdbcWEOO+lXka5IrBi2FlWNSiN4d9ORRPp0X7MXqgDep38f/EYVug
	 UrCfar8JKVd9jAehljZ05CJWhmBZzDu54f54md6XEdljOJqz/HVubYagjSANglsRhxAE5
	 Dx+lLEUDztx1Xr32kE0o/4xsLp9MP+I3aQlOZPwugrE04J7pRx2fesiXEdF7SD6qMt0Tl
	 BJadLlkY2svFtO1TdphrEtpb8BDMFNlSoWYCiNKjj1Ee9gf7/uTYLZN9eiv7BhucqNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=IeDwwdhR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38189606A698
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38189606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=IeDwwdhR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4080285e9.2
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374104; x=1796978904; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=IeDwwdhREouhiEBhGZBJQcZq7vfoIbtIteiFL+lpuk6WE1bTm6sX8cIkZrRS7jjRKw
         3ErXYrOLHyJ3kMCCkpPQix88niUdM/FzZw/yeAULXQm4ARtQtOfgqxe+x7xDHZzct5jb
         gaxAyQ78jl1S5Et3YvBHSZZHDEKhBoo0J29d7yY9xmk8qnznDgtTYCnPpTHY/5IJKiBG
         t8eVwt1n2wEweXG5zJUdg1DvXuOEf4fC5CxTz+YXnOeS3WZhJtoZNynektWn6fd4gehS
         qh+6JbqLUv3/crqzv6LFx8u6rfPNbNq2VjuAkFBsdRbvlCozo1T2hsJ+mIyDSvheZK2O
         e2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374104; x=1796978904;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=qEIzVZIxAX6C0pJFZFMUl9PWActFmzyJ4FGzUPNxVu5W5M4jMiFFJ/or8NeYuktb2s
         T4ZMaGbXQrh51OIy4G6qX8YLOrR42Si65ur/PVPyADbCBURaV3kx7Ymewg8U1UNvCTKK
         ydy7sH92RGGECfksGXfZHPq1awS1RxqxK83kF6FViJ8ODFyAxAzcNwf1Xkhg5izNP3Yk
         Qwn8+3AcQ3HqSRaD0oYe1VTkl0tYlKE0EuSq8ZMFeZPS/E5cmOGZQjuGYTmhof3xsrZ1
         EKNocfptA9yBOD5fBsnHIOUs13tUrtl05Sjt2GlqfA5RKJ14D6shsZ8FNnfBOawGJWU+
         yWzQ==
X-Forwarded-Encrypted: i=1; AL+hErE1fnQRMIKOMwdvsgbwA59kyPqr5ToEKXzPEAnu543hcdnxWRnksi9T+7k0gBIoyQDez9pVFHU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/uw6uD7f3FKx+mVgVaz9KhP6mBXmJx+IbBY2kinrxZeFMVZ+2+
	TQghNu/2eDK+QB98gAAEdbxMN3gktdyLd9EoymQ26tB+G+GNuoIY5l6zZ2ywySK3o0o=
X-Gm-Gg: AZFdTZdsFuqpT9DD472UIhcuzSybsYr59rrNjoYZ/7uEjNHaDQBvkoLjQ9N3SsXW+6P
	B2VtG7CxaUEqerhbSEjzKXY6DOy86bpt1ESkcC0hJ8GHsfycf9luDLQhLJWPcxGbwHhciHN9lmz
	9qHPae4ah46iGjoV2nQkncJWIn78Xx/MtJjpcmcVqpun8F1lsTcdEwYKqo1rAKlKe25pa6ix8sK
	zZLvRjxAmRaE3qp7QfSHIHMd3O4rKr/cq0If2wz5CJM38VImTAscpeFrRaQ3Q2rHKuKD2eRRcc3
	kx4hUJk/jiMqfzRw52Kw+Q5ZqkWjGRJcuGSS5qcMf2YaMAdpRJtKdwPaXSZm9yr32xn9KErFQIG
	uk4OahuxAU/bd4c1NrMgQyMlT0yf1tJ4OuiNK+K4dwooTr5ToUxcD1ChJcWgeHgepjtanPvj3et
	gGHWhV90IDBveMLibYIt7ePbDPR27gt+isMtMdE5uqGT0/4ThFonr6eGxSB5r9bfTbUg1cSmfRo
	8JRl775J+ihUWuGRqB85wX3sQ1auWjyAwB8CzdH72b/7cyFXeoQaKu5oPIZ0UA9UfTKQvxuU0/Z
	Z7ESH11rg/1dpg9/C40=
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bbeb8d0de5mr20720805e9.28.1796374103631;
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm34676285e9.13.2026.12.04.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:07 +0300
Subject: [PATCH v4 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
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
Message-Id: <20261204-double_exception_v4-v4-3-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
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
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: Drop the "NULL on s390" comment (Steffen Eiden)
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..b66689818515 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,8 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +792,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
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

