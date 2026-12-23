Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000939;
	b=Tvz1jG5xGJERBNSu11mqlujD2AuQaQGZN7YCFYWPxkyaZtVngtatWJH+Jj6juwU1L50o
	 ADMgp90+elVr44k67bRA5LjZAsJtq/knid/W6MsEcaHQNwCg5Jt80oPFMD/IxrcRafnWu
	 Pt0xYLcm6FCK24bHEQZVG+OWNMyreBJvyyy/l3HkQtLt7TdZxbri0tHbmUATEdn62hnp5
	 HaovY55cnLJ05xnc+cLLfJ+SDltYtKgCzCrRD2OJ7XCzzVBxg4u6gVz8/G1tArV2NPrGN
	 7iMcyhTtkksisJ0O5epwLIJei+FcHb5O9sC9uhYBj7wVpYUN7tltU1vUEqtZvl51tHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BakKoUb2/DFnQrj381C6COvOa9KkyI+flkb9Z9IJHsc=;
	b=HBVjkvu+jJlemRlZwWU9zXYa5WztTgidfJPiWadKeXoRNhGkFvNDjNEN51axmmKn9r8G
	 wdJ6bBwCGxY8r+Dzi/H0zxbiMVGYz0dBpwWjWbAvoE+3hHm0MugAZHacYlAQK8ydvh6EA
	 e0B6R+YW+SjLfbiu5cuYnGyPYeHrYY7hcp396lldGfH9eAELmQ5NZidITwxERl4xKmGGI
	 8FbMaVAzkc/Kmj398ycP9uUooilMx5i4wYen/Djl7I8OmhkIgMjhS+BrnrEiLxdkHoG7n
	 VbjESRNNXNQlPjcYYIdUKahECLN+nofWovlTxlgXF6AucCTW5LaX7Gp/7cQkpGspTGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOG+w2K3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A1E606A31A;
	Wed, 23 Dec 2026 04:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOG+w2K3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81B191F000D9;
	Wed, 23 Dec 2026 04:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000938;
	bh=BakKoUb2/DFnQrj381C6COvOa9KkyI+flkb9Z9IJHsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GOG+w2K3hY1xDGsVHElvwnecKkD9/a35LnfTc5SQcAOFMkSYWCntkVrS45rbbCicp
	 SYSgLu+2c/dwBwvAH/DQpi4oeE3quX1uhQhjqtTxowp3jI2/YUlCxeGxUgo0gaprgK
	 Lff2WXfLyzxS6fDVmWH5Xw8cgfzSmklLGe7VS1UudIRJogyUgzJ84MzOfxKczETMI2
	 9Zzx2+tffeacfXdac8XrGNO8rpVTkeP6++P+fuz75Xrw2Yjg/EeOGt8FbGRhY2g6gg
	 ZPIIbxlVJzVAc9UQrsz4yLXHqN+8ezv+vDSY3veppGTHqbYIaK96Wri9J2xJdq07jA
	 C50ASdAOZQSUg==
Message-ID: <sashiko-outbox-285518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 68/86] KVM: arm64: pvm: Set the user shadow pool
 multiplier for new VMs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-69-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-69-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:42:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: non-standard /sys/module/kvm/pvm/ ABI in
  kvm_pvm_sysfs_init()
--

commit 62351c7fd3dcc593ba0c9135805bdecbaf718589
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Set the user shadow pool multiplier for new VMs

This commit adds a sysfs knob at /sys/module/kvm/pvm/mmus_per_vcpu so
administrators can configure the per-vCPU user shadow MMU pool multiplier
for newly created PVM VMs.

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index d624b2c1150eb..18bebb2544ec2 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c

[ ... ]

> +int __init kvm_pvm_sysfs_init(void)
> +{
> +	struct module_kobject *mk;
> +	int ret;
> +
> +	if (!IS_ENABLED(CONFIG_SYSFS))
> +		return 0;
> +	/* Built-in module attributes may not have created the KVM node yet. */
> +	mk =3D lookup_or_create_module_kobject(KBUILD_MODNAME);
> +	if (!mk)
> +		return -ENOMEM;
> +	pvm_kobj =3D kobject_create_and_add("pvm", &mk->kobj);

[Severity: Medium]
Should kvm_pvm_sysfs_init() attach a custom pvm directory under
/sys/module/kvm/ using lookup_or_create_module_kobject()?

Documentation/ABI/stable/sysfs-module reserves /sys/module/<MODULENAME> for
module-core entries and parameters/, and warns that built-in directory
creation is not by design and may be removed.  Once merged, the new sysfs
path becomes userspace ABI and cannot easily be moved.

lookup_or_create_module_kobject() is also an unexported module-core helper
with no !CONFIG_SYSFS stub, and it passes module_kset to kset_find_obj()
without a NULL check, which would dereference a NULL kset->list_lock if
early-boot param_sysfs_init() failed.

Documentation/ABI/testing/sysfs-kernel-pvm also uses the /sys/kernel/ naming
convention despite documenting /sys/module/kvm/pvm/mmus_per_vcpu.

Consider exposing a module_param_cb() under /sys/module/kvm/parameters/, or
creating the kobject under kernel_kobj (/sys/kernel/) if the file must only
appear while PVM is active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D68
