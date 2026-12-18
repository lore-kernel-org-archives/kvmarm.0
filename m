Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583457;
	b=qpweILFEscdfnOSvV/hXYfe8zqkJhSicDggxegNVYWSvZGSiHTapVhjADSyxKq45UnAu
	 OUnC2kf3oRWn8NWfXL9Z3f2fcQlJGO65lAVpdTP73Aty4sEeNmH3B7dARATp9JrKKrmT6
	 RoxlBhIdI2XCLkZngixQNaC3oGoVsb8O/fmZT6LEpy+Am+996gayca4ql9lV5ZUIAPJq0
	 8x793VQPiamsnrr7T73lv7yNGKqIr9IKHIYRCpYnzn3JCJylBX5jLeA7rlZswzsmOk8G0
	 6BEArctIKIZZe8HuwdvwJqvlEdg7TMI4K5BXcCpnhQ4mbZojFVw5LYrEdR7isZ20nEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=15ZMJMp+k38rZB8Np2/Rzm++VQgOKebZ8PnKRsEm8xM=;
	b=YYiJZPIA/BNrRWng6w3QL0328oemPoOihPhTGSDtZ37hlSBvCFnGwxEpO5DXQ3Bl8m2i
	 gmgFVxwyrZbK8HBxxYK1K++IYRFHhJn4W8TO+B5n01ADOzu43Tu5m4BCNP6oTVOTntveW
	 PQ6Bnf3wT7dt03JxOwp7qRhDAZ+QGQzu4HeWZHOVGfNzKsRwNMXek19Rxg8wgriUPFFQQ
	 Ku4YWj+t9PK16pXZyDrZHLkLVtEyovDiY1rq8rynGKVXA9mV+cz3Pvw85W3XrH6iv8gwp
	 pMvaALDniHitnH2sgd/cjXiUby/lKfvFSjmZ7r6OB1pSNpjl1jXe2yuKwpliwm9WTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaLtr29+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20D560A2615
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaLtr29+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371D71F00AF0;
	Fri, 18 Dec 2026 08:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583457;
	bh=15ZMJMp+k38rZB8Np2/Rzm++VQgOKebZ8PnKRsEm8xM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UaLtr29+CRAftcN1mQcn3yNhc7uTcKZHXtfA5ltKsviMjzti4Jhblcen0Eo/WDv8t
	 6CStLcWFgPA8qx4RINusLJL7FBviKLZkN2qnojCGogjKZeyoKeTFzCDO007eCFvdJW
	 cdoJGbv2ELA9Rp/V32+PTlT6ypOxOrtRVjojzmyOZbiG/W0lvkLAn7SdnPwkYXgXbP
	 Upu+7E5GXwUpDvbAc+YrJDBgtHs5P7DgNPzLIJAi69alwdJkDcIECYDbo0dfnHiE1U
	 Pg2hfkE2bVGZPxO6fNbah0dvhr26GQP8OvnUwDeTF7BZJmIVUUkT31+nIc/axVXZX4
	 QOogXIwjCFe3g==
From: Oliver Upton <oupton@kernel.org>
To: kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
	Oliver Upton <oupton@kernel.org>
Subject: [PATCH 01/11] KVM: arm64: Freeze counter count after first run
Date: Fri, 18 Dec 2026 00:44:01 -0800
Message-ID: <20261218084411.1798759-2-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218084411.1798759-1-oupton@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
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

From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

PMU configuration is VM-scoped, but SET_NR_COUNTERS can be issued
through any vCPU. Checking only whether that vCPU's PMU has been
initialized allows userspace to change the counter count through an idle
sibling after another vCPU has run.

Reject the attribute once any vCPU has run. This keeps the VM-wide
implemented counter mask and the PMCR_EL0.N value stable after guest
execution begins.

Fixes: b7628c797376 ("KVM: arm64: Allow userspace to limit the number of PMU counters for EL2 VMs")
Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/pmu-emul.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 388a6244e7b2..98cf3f72f60c 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -1133,6 +1133,9 @@ static int kvm_arm_pmu_v3_set_nr_counters(struct kvm_vcpu *vcpu, unsigned int n)
 {
 	struct kvm *kvm = vcpu->kvm;
 
+	if (kvm_vm_has_ran_once(kvm))
+		return -EBUSY;
+
 	if (!kvm->arch.arm_pmu)
 		return -EINVAL;
 
-- 
2.47.3

