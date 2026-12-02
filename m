Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206155;
	b=yHcrR0RGlgl29jkqr+3l93I7aOsG99nedVzkneT9FcQdsV4okdD2P7QDS+Nhmdb9RcU2
	 yUp8ywBHIe/0px2vdMqu+SxA0tYZGTHrFTLgpG6YJcRJxu2BksywntOyuoCoWLWFscBBI
	 5Mx3ucQln/AAJPKcICE/bkKSoCqlBGt8zd9+mRTCiAbzxsMMWp81X7F0x1oSO6cbo2Fa+
	 FsORHlFGDdbpcXV+gun2xT7MJ8uCMkoiKglY8mLkifkYxbLNOF1RKBMp/SWa4i3PFu9l0
	 jDR4GL/UHbJyjvuTHT9RqAWRCXe1q+AUY1ZH+xPEwJiKgx/n8pNZad3F/16Omss3kPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
	b=NS34EfWvySs8fAxnS6rPgH/Ekgyu88pKAlY4QG98pimTGP7WNkzDINK+uHVRElgA0pvm
	 nAt9+y2ZayoMva52G16cV0GE0bWY8MkhocOk4REiOU5K5XKK5Oqv8xbcXIKbKBi/iQvPD
	 jwbKDNhjU/IJa9NTARcDZD+kIM6jarP68FiBoIYqgeOrqobp215g7FYF//wDDIymjrcbP
	 C7vdkQTctGC836sEINS6QMA2c3EKTQGXSjJ43mDOimlQwx6BO/JngqzFQP46rbTGNUebH
	 EibW45BhbiR5+5Zg6pzpqZ+6dpD/feKF96/1Mitn/Ju+eMG0u9FKcJFFkDHIkn1u+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EsPe2C4b;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA55606A325
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA55606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EsPe2C4b
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8177200f8f.2
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206154; x=1796810954; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
        b=EsPe2C4brC7Sj2MO0hTvolDstj8P8BnLk1uJZHzdFDFkKtnLklTDwltwqJWFIHgcRc
         4WEzC450iJgcp/ok0yQqWcg6if02BJN10UzXcboQAx6AOD/r78Va7H2FC6BsdQ2zJ8jq
         /+Na0Tz0vFQ/KMHgLCnhUr06WL6XRCt55KKrYSRdnn55WZPAQZyJVOoOiI6CG3wwrLIk
         ftuiwF32kSMAhFnBE46f/kqQF2oXdZ2eUMetEcoP5WegIf/RNbItyGyp04/gL/4XObck
         TNLr33XtqnLAiUcTjWPDMP7Ts/DWX8biVyWaIWT9vntX61Wlz9NK5gZk8W/UeJO+ot+v
         T4uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206154; x=1796810954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
        b=1RbGvbfMKN6D5kvSAvDFQJ+Jwvmcm3nEKuvpLfM+1mVuW+2Ytk+GmA1ySsM2U+uxRb
         35+h8P5THz6Devks+yxg+KV67txSvcj2IFaxfnNax9nB/86HJdOGmW+/gkQJJ6a5Tenb
         54Zl0FM3jpHG2CrgHT2jKNjfvU0pRwQjyNmDKjCziCBse4pWXcAtXAG7MH/8WGptOhHn
         qooQzKqHN/KVQfRyPEH7l+t65VRMU0TqsxhLYgpinxUCxxfI+4RuyHArj/sdSkcYkRfr
         Wl1SrKNl6B9yPsVBMab8jwEjzP6oWaOBGzeInX/WQeKNLquoUTilpNKd0jPH0LoSGuWV
         aeFg==
X-Forwarded-Encrypted: i=1; AL+hErEIdBD3oKU1Nbd4VwYfdU13sEm2ruyiNTuRz9XEkk+uf2MtdmzFoJysAhsn6CmAiwhzD0y01kg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9IiJKjYV3xrLh1uNOc/RxCt5W/uXM/D0Nu5v0ZgXCpiKPxsc3i
	lCg9fGzhAWYZxbnNUz5L8gg0BU8Wx/8EKzhOT7aFUbSMKvOsluos27/LakDqHX2CmLHcxM3K5ea
	Wuc764fLd+g==
X-Gm-Gg: AZFdTZfnn/Lm3DuZiK/LxMQ8GokZ8bMPNlbxCsZB5w6Qa9n26dNhvLNDys++dYnKYKr
	v9qiwhN+w0iZypN6YUR5sE3ROtvrSbNDb58I328b12qSojzt9GYEEGTOrsZscTa84jwiauBLb4l
	hHT21FuGFIprkLhytVj1vS/g/cAjnDSxno3LQ4SNuHPkvQa81A3D29CpeU0pKd8uMtXWQOJW72D
	5q3oMJ2HkUTztGP51FgURidrxgPzi9TUYk8eubiRVETkAaPmKF+g2ICPdV1C28556biwibPwmrO
	MtQ00DtpSRSG466ZdhBLH6ZkGWM9VxIAxNEEDyJX97Dt7syQjA0avZek/W6lTMUbTUNB/ulDFLw
	GxFqId9oqmn5uK8a6o1fQ1s7XQaeaqsNGQ5QH+hWLf+zs5PpTVrV5Sk+r87rIU6O3UEbNrGScRE
	f0pPzIG63Y2EY/byUoSu+cyXpp5XiEbUGid7FEb0vdn95X6mV3+M17IZ8Hm1atRKFJOoLHmWgpK
	8PwDFyfGbWigLvp2/JPNurian5Xun0CKalAHQPEoNrgtAPY2j8YAr+6kXjHw/kHBgsaK8QKNP4w
	4sebmYLJjwTBHtd3mufNtSird5znZp1w6eP+r/Ul
X-Received: by 2002:a05:6000:111:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4abb4c7aab0mr60776134f8f.45.1796206153525;
        Wed, 02 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm70811945f8f.25.2026.12.02.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:13 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:08:58 +0300
Subject: [PATCH v4 3/5] KVM: arm64: nv: Update the shadow MMU's VMID for AT
 emulation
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
Message-Id: <20261202-nv-tcr2-v4_send-v4-3-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

There is a missing kvm_arm_vmid_update() before the __load_stage2()
in __kvm_at_s1e01_fast().  The bug affects nested virtualization on
arm64.

In KVM a "stage 2" refers to the VM's page table mappings. The
__kvm_at_s1e01_fast() function emulates the AT instruction, which
translates a virtual address the way the MMU would and returns the
result.

Each stage 2 has a VMID, which the hardware uses to tag TLB and
walk-cache entries, so that one VM never uses another's entries.  There
are only 2^8 or 2^16 VMIDs, which is quite limited, so vmid.c hands
them out by generation.  When they run out, a rollover starts a new
generation and flushes the TLBs: the VMIDs active on a CPU at that
moment are kept, and every other VMID can be given to another VM.

The kvm_arm_vmid_update() function checks the VMID's generation, takes
a new VMID if it is from an old generation, and marks it as active on
this CPU.  Without this, the shadow MMU's VMID could be an old one that
now belongs to another VM, or a rollover on another CPU could hand it
to another VM while we are using it.  Either way the AT fills TLB entries
tagged with another VM's VMID.

To fix this, call kvm_arm_vmid_update() to update the VMID before loading
the shadow stage 2.  That marks it as active on the CPU.  Then at the end
of the function, undo that.  Restore the original VMID as active while
checking for and handling rollover.

Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: Unchanged
v3: Unchanged
---
 arch/arm64/kvm/at.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 893bf88f2f75..4a1767704d22 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1476,6 +1476,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		}
 	}
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu);
 
 skip_mmu_switch:
@@ -1530,8 +1531,11 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
-	if (mmu_cs)
+	if (mmu_cs) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
+	}
 
 	return par;
 }

-- 
2.53.0

