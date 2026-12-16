Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405200;
	b=HNjf34VZsvW7Xy4JU5nndDIqV2ChkqWCpd7PvkCrxIGOd2iEyxPkJukjg7LWysErN7tq
	 M7Q2//K6Yzq8p8Z45Pdeo/6yxoj0JuWG5tNemojMxO97B12l2qqiKeI75JswvIBJyq+9d
	 IAMpV98ZBcBqlc3fa93ThKGmnx+UAjgO8AXbiLQBGrLgyid5PkPub3S5BVGApPpLqcmox
	 C8KRihCgFebZT/JTZ60lCrcV4JL+QZpFA5vnopQq4CBTCsC96bqoqegWQV3OGPtSWjr4O
	 +vl6f9BhqAAoIHBMdy3FcqI+y4u6UuYL5geP/b8rfMLw7wEm+dcBhAoO0RbPK+M4N0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
	b=4pmT2z/zGa1UMGGK+Vt3PD3F3XLeFeA6LvHZU+QyoKUeEAsKLlOdGmh1kLzP/+SThw3p
	 HuxxvDYyuN4uJ7vTlsngA5Ckqp8mVlAqUpNR9Cp3eQyazyTahtFGT0KspS6V9NK6mp7fp
	 zG/MWDPvDXUyiuTVQ0cy+I9l5bO04/wyX1FH8UGWifqN5hD2U1pF12EzNtozrfQWRs8kZ
	 NmkC5hezpIFxNMAl86XI7fs6Id9D5iyG/uW/25TSMXxctUZySk4WapUzreVpP8Q74TJy8
	 kPvcJyhZa9WFkqqK0lnXzfAMK4zb+pzGzqqTTu7epRL1Zov41TRtxgeuWyq0anb7HgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Rq2Zw9MZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BDD606A334
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 07:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BDD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Rq2Zw9MZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11275965e9.0
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 23:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405199; x=1798009999; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=Rq2Zw9MZZIalBwMgbCKePMh2vOqBWviuT/AnOkbSv/lurxS/OcNWMgExjP9WjyYw1i
         4bZlmQHFsua37SEUuvhk3RBSLB5x4V6ftGS6FH9F9hXgkJ0zzMA8pKBSAX/bjp1R89j2
         HB0UNMvanmnIcZL07lE1K8//pHBXGf6FkaHoRup2JlTiuPZAvwrQHxvKKr9K8M3YhLDl
         A/k/JN40WpOy9pg+QfaqEhVV0Xvxlg6VArK6Fp/ZpvvEXQMK2ijg3XcnCNV52qWiG94P
         i42V9BBaCFxyvBplDcT2ImksEm8pNp5WA+x1uAMLeHdtdjQSU1SWGe81etcvfRQ0XO05
         RM6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405199; x=1798009999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jk+Vtw4c4mhCujHLLSvu7jRxShYsuHJLTSh4kcELXcw=;
        b=z8kQa6iz3Jf//ug5L3aadWtcgghOH5bA/AU8r9meoYu3mVYgoATveSEgFLRpyyRFah
         C41EIEfnXnGyRDZHQlpUFAPcEoxjXzwvSR0UjRU2VdLKSpdKgI6K4AGCB0As7HL1BvKi
         S8R+mw4kgO51mk2b9FIcVhSweRE+SDBrS7thpmv+DftgpCQLbionn7e9WPjwsswTThUA
         RLVtfEF/p0YTFf3oVSo64fizySDhJW6hftX55fa+FDuyH8AdnAljxPu9F55BeJ/UtC+J
         h46O8XHU5cdCySHC+CXOXgAn9n/wHBElQuio2eNBfqnE5q0C6aI7DHduIT7cUsQpQtwZ
         d5+g==
X-Forwarded-Encrypted: i=1; AL+hErGZwQJ1F+9uhhYQ9Ah6wGWi41kMFV8Uzjnx5xBeBokqmuub/gf8uVwna2oC1N/sPZhEFnvrRpU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHF4Ud7DI0VwMNUdECE7xnVVb+/wc5vahqmw9PSS51SUvFO4Ogd
	E94DxGBLRWvslzgdBst/gcgHQjDaz6ymeQSWkQBXWG4Pd5OoZC7ChVbl+2ffMcoCe10=
X-Gm-Gg: AZFdTZeDDj1xD44STL6rlq0SGYJoXytZfUw4lOg2bLtFE+RHKjqFYe+tYE7RRiOd8cm
	0/kon+ldQA7YnD/uKGJw9RiO7fULXpxwQojXbZVT4q43FEXZR89ywny4JSuwyAuyksW99oq+N3C
	V7SqWbRhW4dyLm5xK3eJWdgtTzgjz/+D2MDAn+uVfp2MWlB9r/Xvu4cDnZqo1PF3M7zgh7rWgTY
	Finw7sfs8zhFH0F3KTuLa483xhOhLqfgQWHH3vUybmJuFSWhE5/Qqnos4LDaZV3+9d7T2j64BF4
	7s7+8Q7E1D9WBsjPMIRcCQf2W7Bjl6vtocHFf4PYu8K8Fm/pBMUqvV+H/tKUjNBG1kP0F9e9tuE
	sxxQFN177jtKKuIl7uIIbn4UmGRAjQ3yhsjKAVYFCQHXExiVvgV+U0NBYbAUb6sn1JxYLcAKmLe
	99ah/XConsRdHh2CujPISLxg7J1oVABn8E6mWMR6e9numB2Agxf4mXDE76aGthYDA3PKWhe/zcc
	qwZNJlvnR62xDsxLgj6fzM9+Xb+KlavNZNtOwMgCRPgY6p/BOHZDqk+LB4+8d3oNUM2aazUNyIL
	Em6+/N+OTozvVQExhsMAB2LENtE9yu2NNeIxBWjKLQ==
X-Received: by 2002:a05:600c:350e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd92e614eemr28872705e9.26.1797405199013;
        Tue, 15 Dec 2026 23:13:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm3597529f8f.21.2026.12.15.23.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:18 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 10:13:10 +0300
Subject: [PATCH 1/3] KVM: arm64: nv: Make non-shareable range TLBIs UNDEF
 if not advertised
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
Message-Id: <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
In-Reply-To: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

CPUs which support nested virtualization also support range TLBIs.
However, a VMM can turn this feature off by clearing ID_AA64ISAR0_EL1.TLB,
so we test for that in kvm_supported_tlbi_ipas2_op().  The problem is that
non-shareable range TLBIs weren't checked.

	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7)

The "ONS" in "TLBI_CRm_IPAONS" stands for "Outer and Non-Shareable".  The
Op2 values are RIPAS2E1OS (3) and RIPAS2LE1OS (7) which end in "OS" and
are outer-shareable.  Add RIPAS2E1 (2) and RIPAS2LE1 (6), which are
non-shareable, as well.  (The inner-shareable Op2 values were tested
earlier in the function).

This probably does not have a large impact in the real world.  However,
I need it to make my new selftest pass.

Fixes: 5d476ca57d7d ("KVM: arm64: nv: Add handling of range-based TLBI operations")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c84182e2d569..ba0a56f6550d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -4110,7 +4110,7 @@ static bool kvm_supported_tlbi_ipas2_op(struct kvm_vcpu *vpcu, u32 instr)
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, OS))
 		return false;
 
-	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7) &&
+	if (CRm == TLBI_CRm_IPAONS && (Op2 == 2 || Op2 == 3 || Op2 == 6 || Op2 == 7) &&
 	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, RANGE))
 		return false;
 

-- 
2.53.0

