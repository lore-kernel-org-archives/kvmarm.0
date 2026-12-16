Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415326;
	b=0/+aQYQmmxbJep32LlOCGDSdLGjjDWk/UspxQzQiNzvVKMugwCbc742G1ZP+c6sHmlsA
	 aD9Y2gctcE4krghJCv3M450i5kUS8CoBCtMsjti0rqomgdHezSS87tB5dbZEV2KVuDquX
	 NeF0MRFta8LlpR9rgVr38q66WPrGjCExzCuL5eAmULCNiDvSRKzd51Qlk3JIishFdQhMQ
	 9haN6hctSLp9o55ZJnjFE3G/SXBhnh/gd/axEgq6JzbVLs3dtK4ycqL8XxD2mPftunenE
	 l/lf2UsdfHr/8jymvxI8oH+BmEFhZm+ssOLpVZQf429TZizvUEWjGQ3ZaOdnPOYnX9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
	b=yypwCo5cma4gSYytTU/RrATHsGjF8qkO7xwOJUUHwS3gp61iXRucZ5F+GIbFbvSdI33/
	 2v1pDMf07QEVxNEDIOhZSfcNQIQcPXFWv5OBS4QNf6QZJcVnRUg0kfScpGsnco1AswXh9
	 G6QjByVRmjo1xdNEPkDBTSnBtHIXVZ3EofHEDgQKCR/+Xn4db+LL25HSMvvYoKSb+UAEO
	 hDu28pL8TX0OYa2d8TSme8fRNy8fpf5Z3nIDsPIma0DtnAgx0x/gHRal6qWEijv9k4Hid
	 np2ZNXqLCcIavuH60pH4sb3OpqhL5WQxClQ+5PcMcy/slPmj37HpEq4BRLXjYGn3yuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=dodY54M8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575BD606A32E
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 10:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575BD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=dodY54M8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so18253075e9.0
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 02:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415325; x=1798020125; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
        b=dodY54M8snQJ8P6TEOuk+Ho3GnJ9p+/RUUCUAsgmep7UA1pDaLB6n7EYuJb2sN+zCo
         6DEmrq0CzDzXMlNF11Qtr9k/kea1NUVMBq85kXQghyiEI35i5gQpqDg/3QKGZF12j9mq
         8GiYhAVuCT725OZSRijIVVFVZBRuLnKuWeY1yYajJ0ADWvWus+BDCIDiCDK67Jvy/68y
         MrDhb98+KtxIpryvNogeR4LUjqTF42cRU41QMuFSGcX6/tSFcHAJx06RbNRVBIYGvbdS
         LNWVrkyb0Ri4hKU9dpjPi1B2nS/6pMsAx4P/CvniOdVKnr7qQglp8gsKxjB8JzqXdWMM
         Gw8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415325; x=1798020125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ql5OfhnNIZQQExU9WaPZqPLfAEC5gNxOF/lTTEpw2wc=;
        b=YcRnBpUy2JxoqFZ7kMREMiFp4Ia4rVYnk3ykbyyj6HkzRe0GLfHUT5GrXTP1ePPIeI
         TTQGAL0wdnM0p+mRImRM45F8P1NMnAcbjEiO4baWW5XaBurPy99H/Zqkg7DP0PD2a/Y2
         88henp0w0Ca2rrjC9PZ+qgDFV6KMOj5Wjitma1u0NH3KoR/3+weHq6mD/AU58CqwBz4K
         kNdcK+t92HqG1+36zr7oEpGL8pYLtuZzAHdkJjmLrSGUdIoIootNFycKQWBtQGnE/zYY
         Bi45CsjziuidPkkR/lleDzECbDjO55n2fuuIcm2kNKU05M8JVPcMB6RNpAE/o+ilQVZw
         UvQg==
X-Forwarded-Encrypted: i=1; AL+hErGcXzrednLPUmLLzr78L60XUivFl5z+/v22PHLUcSJDnAM6NYOP30w4mPMf3bMuc1YcuYvbKB4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBxaso9fpaAtW1aoRLn7d3MbZYjiNx5kvgXlnMyXI6Esl1pT57
	LqmxS8gysm8Uqm8/k3NCjyxQHQeXic+0cqWPwUf+Z9joVCKSMHypVgWRMXRfWfpW09Y=
X-Gm-Gg: AZFdTZeAMLBPKOLDW1AGKGW45oyz2QJFK+WLsZT0F+rM6eb4KjlS+/e1lel15ujLb36
	QuWh625n8xO7m+SETcJ3mXZUfSaArHi66pycPBbuj0BgIrXJcw5ci2rIsvLOpBgxQ+5iHS2Z1ER
	hwOBBCSziR4myq3iZLpT8SYXFL8Pi4IkHaWd0nYMUzl2eUxW6adW/Pj542PESC8hMNASkg/JTL3
	mK0syD52bbi2khyUGItQIPW5v/pZ1weETlWjoD/Y0/rDKXkps3tDC5hbCte7/HrR7laFwWLNiRQ
	934KmP00j6/gD1uR7HIcW2Zvb23QmVgPrFDLJ0HcZ39gIzTetwTxQ8QA8BMr4TUL6/fyAwboQSO
	xayNrFEf9gNaY3uJdvdcoq5+o3+3WmX1fVRqy8xzxbZTlPHZUfsALTyGxU3VNFfPK4xyzvUT/lp
	T1OXC+s7AEiD1WN85qkju309RU9wLpSnVF9NB/Dku7MG/jVXqmU4dWucusRJkvJRmBKi1IwlQXt
	Ao0jE3mvHEga8A2b5YhxgwpJkMuLJ9np5QJnTznR5vx+QQQVAc2a4FJhuACUH6AKk59C/61SPM4
	4kx7XBu9J6DRNKY8A/gEUc+kTuwC7EGnaPq+y8xSiQ==
X-Received: by 2002:a05:600c:8b55:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bd93a096e3mr32778285e9.3.1797415324291;
        Wed, 16 Dec 2026 02:02:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm178452785e9.4.2026.12.16.02.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:03 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:27 +0300
Subject: [PATCH v2 1/4] KVM: arm64: vgic: Set the GIC addresses to
 VGIC_ADDR_UNDEF at VM creation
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
Message-Id: <20261216-vgic-v2-proxy-v2-1-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
In-Reply-To: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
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

Currently, the vgic base addresses are only set to VGIC_ADDR_UNDEF in
kvm_vgic_create().  So, in a VM without an in-kernel vgic the
->vgic_cpu_base address stays at zero which is a valid address.  QEMU
puts its flash starting at address zero.

To trigger this bug, set up a GICv2 host whose GICV region isn't page
aligned.  For example, a 64K-page host booted with ACPI.  This host will
print this at boot:

   kvm [1]: GICV region size/alignment is unsafe, using trapping (reduced performance)

Then, boot a VM without a vgic such as QEMU with "kernel-irqchip=off".

Here is where the second half comes into play.  The
__vgic_v2_perform_cpuif_access() function checks:

arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
    49          /* If not for GICV, move on */
    50          if (fault_ipa <  vgic->vgic_cpu_base ||
    51              fault_ipa >= (vgic->vgic_cpu_base + KVM_VGIC_V2_CPU_SIZE))
    52                  return 0;

The ->vgic_cpu_base is zero and KVM_VGIC_V2_CPU_SIZE is 8k.  (Although
the second page can't be accessed).  So the vgic-v2-cpuif-proxy will
try to emulate 32-bit reads and writes to the first 4k.  These accesses
should go to QEMU's flash but will instead go to the host's GICV.
(Instruction fetches work so the firmware can still execute from that
page, only reads and writes are affected.)

Reading from the host's GICV is a small information leak.  It exposes
the GICV state left by the previous VM to run on that CPU.

Fix this by setting dist->vgic_dist_base and dist->vgic_cpu_base to
VGIC_ADDR_UNDEF in kvm_vgic_early_init().  This ensures that the
"if (fault_ipa < vgic->vgic_cpu_base)" test in
__vgic_v2_perform_cpuif_access() returns early.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: New patch.

Sashiko complained that ->vgic_cpu_base shares a union with the GICv3
rd_regions list, but that's fine.  It's a list head and it needs to
be initialized before it can be used.  Whether it's set to zero at the
start or all ones, doesn't make a difference.  The INIT_LIST_HEAD()
happens in kvm_vgic_create() for a GICv3 vgic and nothing uses it before
that.
---
 arch/arm64/kvm/vgic/vgic-init.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..85b9347b44ff 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -54,6 +54,8 @@ void kvm_vgic_early_init(struct kvm *kvm)
 	struct vgic_dist *dist = &kvm->arch.vgic;
 
 	xa_init_flags(&dist->lpi_xa, XA_FLAGS_LOCK_IRQ);
+	dist->vgic_dist_base = VGIC_ADDR_UNDEF;
+	dist->vgic_cpu_base = VGIC_ADDR_UNDEF;
 }
 
 /* CREATION */

-- 
2.53.0

