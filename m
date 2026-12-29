Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=20.188.111.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510725;
	b=lyRHSfaLqsaVunt/cBI48X/SFEOlqu9ZqrDLTuVuoksp3wgVgAb79VJ8xjug6pTJjrri
	 U+q4vWrcTO4khaGFPSAo10C8lpeIUtukG7A7JbcMKRIfBzveN7qBmHeTkBgpVKUSy1kqS
	 ZegVq8Q4hCHvw8478QXBVYtFZOGl6MbwvgmGQ15Cjl0jbqDcU4wcEdgLU/bKtDAMolqKE
	 qM16EyONq3FMRdpQ/OTWz9mV9lKjSXjCNFYUVEw4Dtk7HVFan/HoBGotZZSxctIB09GVx
	 IrKiuSoNQtsA4xLld/m2xkP3urq3tj4zZrVcSk0PID94MNfzudM0LzX8BtF+oF9JVqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510725;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vDdgX3VGMkXP6mOPmV+OYXRnsyNA0fdyDIMSf+6hUiI=;
	b=rmSEsa3OpTuiZNmIT5tLwLAZUE4ljWYebo8DAlrlnBLgmGc8yc/a5YSClFrUFNs99ow/
	 DPJ7SqnmumJOWtP0dDkLe1B9wYst4VUctwdzHow3P2KpeuNipusGE7d6gIqwCxLgmfL7/
	 C5KhntJOXxMM+RJ+X1hAYO8OkA4lRGCRvgZWTQlR8e2e1ZygL/+I6aiHns2TPqAl8YQhf
	 oYd+WCleqothwYaCoDyCD1LYvBG9TlkaDRArNBCizAH8E5AiSvuBITACzQQcxRzxEyzEc
	 NsmlWWZ+sPqFemS8flD8wcy4CitQSAT18rc3JI19Fxs6nZI8p7bB61Q8dfMS2jRf+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=20.188.111.126
Received: from azure-sdnproxy.icoremail.net (l-sdnproxy.icoremail.net [20.188.111.126])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84722606A31F;
	Tue, 29 Dec 2026 02:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84722606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEDGzBBkGDNrw1I0AA--.62447S3;
	Tue, 29 Dec 2026 10:18:28 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: kvmarm@lists.linux.dev,
	maz@kernel.org,
	oupton@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	Sascha.Bischoff@arm.com,
	jic23@kernel.org,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lkp@intel.com,
	julia.lawall@inria.fr
Subject: [PATCH 2/2] KVM: arm64: gic-v5: Annotate the IRS lock requirement for VPE setup
Date: Tue, 29 Dec 2026 10:18:09 +0800
Message-Id: <20261229021809.1852928-2-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
References: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowEDGzBBkGDNrw1I0AA--.62447S3
X-Coremail-Antispam: 1UD129KBjvJXoW7tr1xuFy7Gr47AF45uFW7Arb_yoW8GFyrpF
	s8uas7ZryfWF47Xa4Dt3Z3ZF1Y9398Jry5W3yrJ34xAr1UZFWkZa4Sy3WSqr4qgr9agrW8
	Zw13t3WYvr13K37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmKb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_GFv_Wrylc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s02
	6xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_Jr
	I_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v2
	6r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j
	6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU3OzVUUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAATsW

vgic_v5_irs_set_up_vpe() asserts that vgic_v5_irs_lock is held, but
the lock requirement is invisible to callers during context analysis.
Its only caller, vgic_v5_db_set_vcpu_affinity(), already holds the
lock across the VPE_MAKE_VALID case.

Add __must_hold() so that the compiler can check future callers too.
Keep the lockdep assertion for runtime checking.

Developed with assistance from OpenAI Codex.

Fixes: d749533c006d ("KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261227220657.2XuULUJ3-lkp@intel.com/
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Link: https://lore.kernel.org/r/0da64c5e-22aa-df6e-67d6-55bd27099a5c@inria.fr/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99a..6e3dbc24bf2 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -339,6 +339,7 @@ static int vgic_v5_irs_set_vist_invalid(u16 vm_id, bool spi_ist)
 
 static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
 				  irq_hw_number_t db_hwirq)
+	__must_hold(&vgic_v5_irs_lock)
 {
 	u64 vmap_vper, dbr, selr;
 	u32 statusr, cr0;
-- 
2.34.1

