Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492082;
	b=xP/it1HZRQ5jJSZL67LrXEnyptwqDld9pOjHD5AQc4Tx8hlRl8yW9BHA7DnSUrA8BcfO
	 p4T7WuNY1QEKfkwxE/PQdOdMKK2T3mKeJQJ5kdhvsc9/aKgnmwK+9oqNMo0Npc5oGPyLI
	 6+kWRkBXjc1WJT43gBlM4WUSaMv9u4Tyt3zpIVhuSwbmRmcbnOfveiM0e2PdjenY0tpW6
	 7iVZM+OxHBtHRL6kXoVh3+1RlN0NDoyoNe78LaX/PMaEhbtVtSVM9Qq5GjJjhA899cyR/
	 aZ7sGPauxaw3PNjr7NFghdhwxJT0xup3y71cqrOyNCnI2hOgk+ecY30nruTNrKaUDIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492082;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HWIdVXuMa/M/Yk74XtYi80364HYzve0I7JVVOX/B+VI=;
	b=oc1ZiWtx5fGoBzMJKTP+Ibzr8N5wBWg05KNNtCoIGBOLt1Tim67+z0XaE+I5OeY1ibgk
	 ABUY6k8DWK2RvnJa3SGKjwQST7dJSWBe56LYUgrrCZhA1K8VQrdcmwE3t3GCiZpYYRguC
	 XwVnPqXmjlDw4UbnXbE0oNIXbtQVuzPu/kIqHAObPyM6NLMD9zXcnuoodjH/GirwAu9Bw
	 GTsbEavwIHZBSaXVy2KI9ATRAZjV/ZMJHmtsxtIgdS+v8khs9Y2ttpej4mrVVDrgivLZR
	 f87SKknqPHHkLRYkgDguXNphWa61MUOAQh9BVdQf0Is66ZxoY56zWtg8KKrVVCMeJhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E004F606A69D;
	Mon, 28 Dec 2026 21:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E004F606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEBGzxiLzzJrYjEzAA--.61061S2;
	Tue, 29 Dec 2026 05:07:35 +0800 (CST)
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
Subject: [PATCH 0/2] KVM: arm64: vgic: Enable context checking of the VPE setup lock
Date: Tue, 29 Dec 2026 05:07:17 +0800
Message-Id: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:MgGowEBGzxiLzzJrYjEzAA--.61061S2
X-Coremail-Antispam: 1UD129KBjvJXoWrtrWUZryfWF48GrWUWw4rZrb_yoW8JrWDpa
	sxJ3W3AFZ7GF4SgF4ayan3A343tw18Jr4rtrWfGw1xAF1j9ryxJ3WrtwnrurW5Wr92qrWU
	Xw4kKrn5uryUGaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_GFv_Wrylc2xSY4AK67AK6F4l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUB2QDUUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAKsP

Checking the IRS lock requirement reported by Coccinelle exposed
a build failure. Clang could not parse the queue_irq_unlock
annotation because struct vgic_irq was still incomplete.

Patch 1 moves struct irq_ops below struct vgic_irq so the annotation
can be checked. Patch 2 makes the existing IRS lock requirement
visible to the compiler at VPE setup call sites.

I independently reproduced the build failure and verified the fix
with Clang 23 on arm64 defconfig, using the following make arguments
with CONFIG_WARN_CONTEXT_ANALYSIS=y:

  CONTEXT_ANALYSIS_vgic/vgic-v5.o=y arch/arm64/kvm/vgic/vgic-v5.o

I also reran must_hold.cocci and the arm64 GCC build. The VPE
warning disappeared and the other four diagnostics were unchanged.
The tests covered compilation and static analysis only.

Developed with assistance from OpenAI Codex.

zengwenzheng (2):
  KVM: arm64: vgic: Define struct vgic_irq before struct irq_ops
  KVM: arm64: gic-v5: Annotate the IRS lock requirement for VPE setup

 arch/arm64/kvm/vgic/vgic-v5.c |  1 +
 include/kvm/arm_vgic.h        | 80 +++++++++++++++++------------------
 2 files changed, 40 insertions(+), 41 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.34.1

